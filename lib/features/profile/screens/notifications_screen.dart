import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_button.dart';
import '../../../models/notification.dart';
import '../../../providers/app_providers.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Notifications', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() => _selectedFilter = value);
              ref
                  .read(notificationsProvider.notifier)
                  .fetchNotifications(unreadOnly: value == 'Unread');
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'All',
                child: Text('All Notifications'),
              ),
              const PopupMenuItem(value: 'Unread', child: Text('Unread Only')),
              const PopupMenuItem(
                value: 'Appointments',
                child: Text('Appointments'),
              ),
              const PopupMenuItem(value: 'Cases', child: Text('Case Updates')),
              const PopupMenuItem(value: 'Messages', child: Text('Messages')),
              const PopupMenuItem(value: 'Payments', child: Text('Payments')),
            ],
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filter',
          ),
          if (ref.watch(notificationsProvider).value?.any((n) => !n.isRead) ??
              false)
            TextButton(
              onPressed: () =>
                  ref.read(notificationsProvider.notifier).markAllAsRead(),
              child: Text('Mark All Read', style: AppTextStyles.link),
            ),
        ],
      ),
      body: notificationsAsync.when(
        data: (notifications) {
          final filtered = _selectedFilter == 'All'
              ? notifications
              : notifications
                    .where((n) => _matchesFilter(n, _selectedFilter))
                    .toList();

          if (filtered.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.builder(
            padding: const EdgeInsets.all(
              AppDimensions.screenPaddingHorizontal,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.only(
                bottom: index == filtered.length - 1 ? 0 : AppDimensions.space3,
              ),
              child: _NotificationCard(
                notification: filtered[index],
                onTap: () => _handleNotificationTap(context, filtered[index]),
              ),
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.primaryGreen),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: AppColors.error),
              const SizedBox(height: AppDimensions.space3),
              Text(
                'Failed to load notifications',
                style: AppTextStyles.titleMedium,
              ),
              const SizedBox(height: AppDimensions.space3),
              AppButton.primary(
                text: 'Retry',
                isFullWidth: false,
                onPressed: () => ref.refresh(notificationsProvider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _matchesFilter(Notification notification, String filter) {
    switch (filter) {
      case 'Unread':
        return !notification.isRead;
      case 'Appointments':
        return notification.type == NotificationType.appointmentReminder ||
            notification.type == NotificationType.appointmentRequest;
      case 'Cases':
        return notification.type == NotificationType.caseUpdate ||
            notification.type == NotificationType.hearingDate;
      case 'Messages':
        return notification.type == NotificationType.newMessage;
      case 'Payments':
        return notification.type == NotificationType.paymentReceipt;
      default:
        return true;
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.space6),
              decoration: BoxDecoration(
                color: AppColors.softMint,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_none,
                size: 64,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: AppDimensions.space4),
            Text('No Notifications', style: AppTextStyles.headlineMedium),
            const SizedBox(height: AppDimensions.space2),
            Text(
              _selectedFilter == 'Unread'
                  ? 'All caught up! No unread notifications.'
                  : 'No notifications in this category.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _handleNotificationTap(BuildContext context, Notification notification) {
    if (!notification.isRead) {
      ref.read(notificationsProvider.notifier).markAsRead(notification.id);
    }

    if (notification.actionUrl != null) {
      context.push(notification.actionUrl!);
    } else {
      switch (notification.type) {
        case NotificationType.appointmentReminder:
        case NotificationType.appointmentRequest:
          context.push('/lawyers/my-appointments');
          break;
        case NotificationType.caseUpdate:
        case NotificationType.hearingDate:
          context.push('/cases');
          break;
        case NotificationType.newMessage:
          context.push('/chat');
          break;
        case NotificationType.paymentReceipt:
          context.push('/profile');
          break;
        default:
          break;
      }
    }
  }
}

class _NotificationCard extends StatelessWidget {
  final Notification notification;
  final VoidCallback onTap;

  const _NotificationCard({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimensions.space4),
      color: notification.isRead
          ? AppColors.cardBackground
          : AppColors.softMint.withValues(alpha: 0.3),
      border: Border.all(
        color: notification.isRead
            ? AppColors.borderLight
            : AppColors.primaryGreen.withValues(alpha: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space2),
            decoration: BoxDecoration(
              color: notification.type.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              notification.type.icon,
              color: notification.type.color,
              size: 20,
            ),
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: notification.isRead
                              ? FontWeight.normal
                              : FontWeight.w600,
                        ),
                      ),
                    ),
                    if (!notification.isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryGreen,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space1),
                Text(
                  notification.body,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.space2),
                Text(
                  _formatTime(notification.createdAt),
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime? date) {
    if (date == null) return '';
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d, yyyy').format(date);
  }
}
