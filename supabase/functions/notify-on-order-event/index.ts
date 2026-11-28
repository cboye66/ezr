/**
 * notify-on-order-event
 *
 * Called by a Supabase Database Webhook on the `orders` table for
 * INSERT and UPDATE events.
 *
 * INSERT  → sends "New order received" to every retailer whose shop
 *            appears in the order items, resolved server-side from the
 *            `settings` table (not trusted from client-supplied shopUserIds).
 * UPDATE  → if `status` changed, sends "Order status updated" to the
 *            shopper (order.userId).
 *
 * Also inserts a row into the `notifications` table for each recipient
 * so the in-app bell icon stays in sync.
 *
 * Required env vars (Supabase Dashboard → Edge Functions → Secrets):
 *   FCM_SERVER_KEY   – Firebase Cloud Messaging legacy server key
 *   WEBHOOK_SECRET   – arbitrary secret set when creating the DB webhook;
 *                      validated against x-supabase-signature header
 *   SUPABASE_URL     – auto-injected
 *   SUPABASE_SERVICE_ROLE_KEY – auto-injected
 */

import { serve } from 'https://deno.land/std@0.168.0/http/server.ts';
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

const FCM_LEGACY_URL = 'https://fcm.googleapis.com/fcm/send';

interface CartItem {
  businessName?: string;
}

interface OrderRecord {
  id: string | number;
  userId: string;
  status: string;
  items?: CartItem[];
}

interface WebhookPayload {
  type: 'INSERT' | 'UPDATE';
  table: string;
  record: OrderRecord;
  old_record?: OrderRecord;
}

serve(async (req: Request) => {
  try {
    // ── Webhook signature validation ──────────────────────────────────────
    const webhookSecret = Deno.env.get('WEBHOOK_SECRET');
    if (webhookSecret) {
      const signature = req.headers.get('x-supabase-signature') ?? '';
      const body = await req.text();
      const valid = await verifyHmac(webhookSecret, body, signature);
      if (!valid) {
        console.error('Invalid webhook signature');
        return new Response('Unauthorized', { status: 401 });
      }
      // Parse body we already read
      const payload: WebhookPayload = JSON.parse(body);
      return await handlePayload(payload, req);
    }
    // No WEBHOOK_SECRET configured — still process but warn
    console.warn('WEBHOOK_SECRET not set; requests are unauthenticated');
    const payload: WebhookPayload = await req.json();
    return await handlePayload(payload, req);
  } catch (err) {
    console.error('notify-on-order-event error:', err);
    return new Response(String(err), { status: 500 });
  }
});

async function handlePayload(payload: WebhookPayload, _req: Request): Promise<Response> {
  const { type, record, old_record } = payload;

  const supabase = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
  );

  const fcmKey = Deno.env.get('FCM_SERVER_KEY');
  if (!fcmKey) {
    console.error('FCM_SERVER_KEY not set');
    return new Response('FCM_SERVER_KEY missing', { status: 500 });
  }

  if (type === 'INSERT') {
    // Resolve retailer userIds server-side from the `settings` table.
    // We trust businessNames from the order items but look up userIds ourselves.
    const businessNames = [
      ...new Set(
        (record.items ?? [])
          .map((i: CartItem) => (i.businessName ?? '').trim())
          .filter(Boolean),
      ),
    ];

    if (businessNames.length > 0) {
      const { data: shops, error } = await supabase
        .from('settings')
        .select('userId, businessName')
        .in('businessName', businessNames);

      if (error) console.error('settings lookup error:', error.message);

      for (const shop of shops ?? []) {
        const retailerUserId = shop.userId as string;
        const tokens = await getDeviceTokens(supabase, retailerUserId);
        for (const token of tokens) {
          await sendFcm(fcmKey, token, {
            title: 'New order received',
            body: `Order #${record.id} has been placed.`,
            data: { type: 'new_order', orderId: String(record.id) },
          });
        }
        await insertNotification(supabase, {
          userId: retailerUserId,
          title: 'New order received',
          body: `Order #${record.id} has been placed.`,
          type: 'new_order',
          orderId: String(record.id),
        });
      }
    }
  }

  if (type === 'UPDATE') {
    const statusChanged = old_record && old_record.status !== record.status;
    if (statusChanged) {
      const shopperId = record.userId;
      const tokens = await getDeviceTokens(supabase, shopperId);
      const statusLabel = humanStatus(record.status);

      for (const token of tokens) {
        await sendFcm(fcmKey, token, {
          title: 'Order update',
          body: `Your order #${record.id} is now ${statusLabel}.`,
          data: { type: 'order_status_update', orderId: String(record.id) },
        });
      }
      await insertNotification(supabase, {
        userId: shopperId,
        title: 'Order update',
        body: `Your order #${record.id} is now ${statusLabel}.`,
        type: 'order_status_update',
        orderId: String(record.id),
      });
    }
  }

  return new Response('ok', { status: 200 });
}

// ---------------------------------------------------------------------------

async function verifyHmac(secret: string, body: string, signature: string): Promise<boolean> {
  try {
    const enc = new TextEncoder();
    const key = await crypto.subtle.importKey(
      'raw', enc.encode(secret), { name: 'HMAC', hash: 'SHA-256' }, false, ['verify'],
    );
    const sigBytes = hexToBytes(signature);
    return await crypto.subtle.verify('HMAC', key, sigBytes, enc.encode(body));
  } catch {
    return false;
  }
}

function hexToBytes(hex: string): Uint8Array {
  const bytes = new Uint8Array(hex.length / 2);
  for (let i = 0; i < bytes.length; i++) {
    bytes[i] = parseInt(hex.slice(i * 2, i * 2 + 2), 16);
  }
  return bytes;
}

async function getDeviceTokens(supabase: ReturnType<typeof createClient>, userId: string): Promise<string[]> {
  const { data, error } = await supabase
    .from('device_tokens')
    .select('token')
    .eq('user_id', userId);
  if (error) {
    console.error('getDeviceTokens error:', error.message);
    return [];
  }
  return (data ?? []).map((row: { token: string }) => row.token);
}

async function sendFcm(
  serverKey: string,
  token: string,
  payload: { title: string; body: string; data?: Record<string, string> },
): Promise<void> {
  const body = JSON.stringify({
    to: token,
    notification: { title: payload.title, body: payload.body, sound: 'default' },
    data: payload.data ?? {},
  });

  const res = await fetch(FCM_LEGACY_URL, {
    method: 'POST',
    headers: {
      Authorization: `key=${serverKey}`,
      'Content-Type': 'application/json',
    },
    body,
  });

  if (!res.ok) {
    const text = await res.text();
    console.error(`FCM send failed for token …${token.slice(-8)}: ${text}`);
  }
}

async function insertNotification(
  supabase: ReturnType<typeof createClient>,
  n: { userId: string; title: string; body: string; type: string; orderId: string },
): Promise<void> {
  const { error } = await supabase.from('notifications').insert({
    user_id: n.userId,
    title: n.title,
    body: n.body,
    type: n.type,
    order_id: n.orderId,
    read: false,
  });
  if (error) console.error('insertNotification error:', error.message);
}

function humanStatus(status: string): string {
  switch (status) {
    case 'OrderStatus.delivered':  return 'delivered';
    case 'OrderStatus.shipped':    return 'on its way';
    case 'OrderStatus.processing': return 'being processed';
    case 'OrderStatus.cancelled':  return 'cancelled';
    default:                        return 'pending';
  }
}
