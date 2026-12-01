import 'package:easyriz/features/shop/models/coupon_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CouponRepository extends GetxController {
  static CouponRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  // ── Shopper-side ──────────────────────────────────────────────────────────

  Future<CouponModel?> fetchCoupon(String code) async {
    final rows = await supabaseClient
        .from('coupons')
        .select()
        .eq('code', code.trim().toUpperCase())
        .eq('is_active', true)
        .limit(1);
    if (rows.isEmpty) return null;
    return CouponModel.fromMap(rows.first);
  }

  Future<int> getUserRedemptionCount(String couponId, String userId) async {
    final rows = await supabaseClient
        .from('coupon_redemptions')
        .select('id')
        .eq('coupon_id', couponId)
        .eq('user_id', userId);
    return rows.length;
  }

  Future<void> recordRedemption(String couponId, String userId) async {
    await supabaseClient.from('coupon_redemptions').insert({
      'coupon_id': couponId,
      'user_id': userId,
    });
  }

  // ── Admin-side ────────────────────────────────────────────────────────────

  /// Fetches all coupons. Pass [createdBy] to scope to a retailer's own coupons.
  Future<List<CouponModel>> getAllCoupons({String? createdBy}) async {
    var query = supabaseClient.from('coupons').select().order('created_at', ascending: false);
    final rows = await query;
    final all = rows.map((r) => CouponModel.fromMap(r)).toList();
    if (createdBy != null) {
      return all.where((c) => c.createdBy == createdBy).toList();
    }
    return all;
  }

  Future<CouponModel> createCoupon(CouponModel coupon) async {
    final row = await supabaseClient
        .from('coupons')
        .insert(coupon.toMap())
        .select()
        .single();
    return CouponModel.fromMap(row);
  }

  Future<void> updateCoupon(String id, Map<String, dynamic> data) async {
    await supabaseClient.from('coupons').update(data).eq('id', id);
  }

  Future<void> deleteCoupon(String id) async {
    await supabaseClient.from('coupons').delete().eq('id', id);
  }

  /// Returns true if a coupon with [code] already exists (case-insensitive).
  Future<bool> codeExists(String code, {String? excludeId}) async {
    var query = supabaseClient
        .from('coupons')
        .select('id')
        .eq('code', code.trim().toUpperCase());
    final rows = await query;
    if (excludeId == null) return rows.isNotEmpty;
    return rows.any((r) => r['id'].toString() != excludeId);
  }
}

