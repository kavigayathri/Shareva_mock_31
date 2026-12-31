import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

enum _NotificationType { request, approved, rejected, returned }

class _AppNotification {
  final String id;
  final String title;
  final String body;
  final String time;
  final _NotificationType type;
  bool isRead;

  _AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_AppNotification> _notifications = [
    _AppNotification(
      id: 'n1',
      title: 'New Borrow Request',
      body: 'David Brooks requested your Hedge Trimmer & Shears for Jan 2 – Jan 4.',
      time: '10m ago',
      type: _NotificationType.request,
    ),
    _AppNotification(
      id: 'n2',
      title: 'Request Approved',
      body: 'Maya Lin approved your request for Cordless Hammer Drill.',
      time: '2h ago',
      type: _NotificationType.approved,
    ),
    _AppNotification(
      id: 'n3',
      title: 'Request Rejected',
      body: 'Priya Nair declined your request for Electric Pressure Washer.',
      time: '1d ago',
      type: _NotificationType.rejected,
      isRead: true,
    ),
    _AppNotification(
      id: 'n4',
      title: 'Tool Return Confirmed',
      body: 'Socket & Wrench Set (68 pc) return has been confirmed. Thank you!',
      time: '3d ago',
      type: _NotificationType.returned,
      isRead: true,
    ),
  ];

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final item = _notifications[index];
          final (icon, color, bg) = switch (item.type) {
            _NotificationType.request => (
                Icons.inbox_rounded,
                AppColors.pending,
                AppColors.pendingBg,
              ),
            _NotificationType.approved => (
                Icons.check_circle_rounded,
                AppColors.available,
                AppColors.availableBg,
              ),
            _NotificationType.rejected => (
                Icons.cancel_rounded,
                AppColors.error,
                const Color(0xFFFEE2E2),
              ),
            _NotificationType.returned => (
                Icons.assignment_turned_in_rounded,
                AppColors.primaryDark,
                AppColors.primaryLight,
              ),
          };

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: item.isRead
                  ? AppColors.surface
                  : AppColors.primaryLight.withOpacity(0.28),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: item.isRead ? AppColors.border : AppColors.primary.withOpacity(0.3),
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight:
                            item.isRead ? FontWeight.w600 : FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    item.time,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  item.body,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              onTap: () => setState(() => item.isRead = true),
            ),
          );
        },
      ),
    );
  }
}
