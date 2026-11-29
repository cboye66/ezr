import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    NotificationController.instance.loadNotifications();
  }

  @override
  Widget build(BuildContext context) {
    final controller = NotificationController.instance;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          Obx(() => controller.unreadCount.value > 0
              ? TextButton(
                  onPressed: controller.markAllRead,
                  child: const Text('Mark all read'),
                )
              : const SizedBox.shrink()),
          Obx(() => controller.notifications.isNotEmpty
              ? PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'clear') {
                      showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Clear notifications'),
                          content: const Text('Remove all notifications? This cannot be undone.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                            TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Clear all')),
                          ],
                        ),
                      ).then((confirmed) {
                        if (confirmed == true) controller.clearAll();
                      });
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'clear', child: Text('Clear all')),
                  ],
                )
              : const SizedBox.shrink()),
        ],
      ),
      body: Obx(() {
        final items = controller.notifications;
        if (items.isEmpty) {
          return const Center(child: Text('No notifications yet.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final n = items[index];
            return ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: n.orderId != null
                  ? () => NotificationController.instance.navigateToOrder(n.orderId!, type: n.type)
                  : null,
              leading: Icon(
                Icons.notifications_outlined,
                color: n.isRead
                    ? Theme.of(context).colorScheme.outline
                    : Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                n.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: n.isRead ? FontWeight.normal : FontWeight.bold,
                    ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.body, style: Theme.of(context).textTheme.bodySmall),
                  if (n.createdAt != null)
                    Text(
                      n.formattedCreatedAt,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
