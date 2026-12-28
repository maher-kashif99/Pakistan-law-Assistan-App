import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../models/notification.dart';
import '../../../providers/app_providers.dart';

/// Shell of the customer area: hosts the bottom navigation bar.
class CustomerDashboard extends ConsumerWidget {
  const CustomerDashboard({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications = ref.watch(notificationsProvider).value;

    // Badges only reflect unread items, so they disappear once handled.
    final hasLawyerUpdates =
        notifications?.any(
          (n) =>
              !n.isRead &&
              (n.type == NotificationType.hireRequest ||
                  n.type == NotificationType.appointmentRequest),
        ) ??
        false;
    final hasUnread = notifications?.any((n) => !n.isRead) ?? false;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: navigationShell,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        decoration: BoxDecoration(
          color: const Color(0xFF013D22),
          border: Border.all(
            color: const Color(0xFFD4A017).withValues(alpha: 0.45),
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 24,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            iconTheme: WidgetStateProperty.resolveWith(
              (states) => IconThemeData(
                color: states.contains(WidgetState.selected)
                    ? const Color(0xFF013D22)
                    : const Color(0xFFD4A017),
              ),
            ),
            labelTextStyle: WidgetStateProperty.resolveWith(
              (states) => TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: states.contains(WidgetState.selected)
                    ? const Color(0xFFF2C94C)
                    : const Color(0xFFD4A017),
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            height: 68,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
            indicatorColor: const Color(0xFFF2C94C),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              _destination(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                label: 'Home',
              ),
              _destination(
                icon: Icons.chat_bubble_outline,
                selectedIcon: Icons.chat_bubble,
                label: 'Chat',
              ),
              _destination(
                icon: Icons.balance_outlined,
                selectedIcon: Icons.balance,
                label: 'Lawyers',
                showBadge: hasLawyerUpdates,
              ),
              _destination(
                icon: Icons.folder_outlined,
                selectedIcon: Icons.folder,
                label: 'Cases',
              ),
              _destination(
                icon: Icons.person_outline,
                selectedIcon: Icons.person,
                label: 'Profile',
                showBadge: hasUnread,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static NavigationDestination _destination({
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    bool showBadge = false,
  }) {
    Widget badged(IconData data) => Badge(
      smallSize: 8,
      backgroundColor: AppColors.error,
      isLabelVisible: showBadge,
      child: Icon(data),
    );

    return NavigationDestination(
      icon: badged(icon),
      selectedIcon: badged(selectedIcon),
      label: label,
    );
  }
}

/// Home tab of the customer area.
class CustomerHomeScreen extends ConsumerWidget {
  const CustomerHomeScreen({super.key});

  static const List<QuickAction> _actions = [
    QuickAction(
      title: 'AI Legal Chat',
      subtitle: 'Ask legal questions',
      icon: Icons.smart_toy,
      route: '/dashboard/ai-assistant',
    ),
    QuickAction(
      title: 'Find Lawyers',
      subtitle: 'Connect with advocates',
      icon: Icons.groups,
      route: '/lawyers',
    ),
    QuickAction(
      title: 'My Cases',
      subtitle: 'Track your cases',
      icon: Icons.folder,
      route: '/cases',
    ),
    QuickAction(
      title: 'Legal Documents',
      subtitle: 'Create & manage docs',
      icon: Icons.description,
      route: '/documents',
    ),
    QuickAction(
      title: 'Document Scanner',
      subtitle: 'Scan and analyze',
      icon: Icons.document_scanner_outlined,
      route: '/documents/scanner',
    ),
    QuickAction(
      title: 'Legal Search',
      subtitle: 'Explore Pakistani laws',
      icon: Icons.search,
      route: '/dashboard/legal-search',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final unreadCount =
        ref
            .watch(notificationsProvider)
            .value
            ?.where((n) => !n.isRead)
            .length ??
        0;

    final fullName = (user?.fullName ?? '').trim();
    final firstName = fullName.isEmpty
        ? 'there'
        : fullName.split(RegExp(r'\s+')).first;
    final initial = fullName.isEmpty
        ? 'U'
        : String.fromCharCode(fullName.runes.first).toUpperCase();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildHeader(context, firstName, initial, unreadCount),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.screenPaddingHorizontal,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAiCard(context),
                const SizedBox(height: AppDimensions.space6),
                _buildQuickActions(context),
                const SizedBox(height: AppDimensions.space6),
                _buildUpdatesCard(context, unreadCount),
                const SizedBox(height: AppDimensions.space6),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  /// Dark green header with greeting, notification bell, avatar and the
  /// search pill overlapping its bottom edge.
  Widget _buildHeader(
    BuildContext context,
    String firstName,
    String initial,
    int unreadCount,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppDimensions.screenPaddingHorizontal,
        MediaQuery.paddingOf(context).top + 20,
        AppDimensions.screenPaddingHorizontal,
        24,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF013D22),
        image: DecorationImage(
          image: AssetImage('assets/images/home_flag_bg.png'),
          fit: BoxFit.cover,
          alignment: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_getGreeting()},',
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.textOnPrimary,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      firstName,
                      style: AppTextStyles.headlineLarge.copyWith(
                        color: AppColors.textOnPrimary,
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Your Legal Assistance Partner',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textOnPrimary.withValues(alpha: 0.85),
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => context.push('/profile/notifications'),
                tooltip: unreadCount > 0
                    ? 'Notifications, $unreadCount unread'
                    : 'Notifications',
                style: IconButton.styleFrom(backgroundColor: Colors.white),
                icon: Badge(
                  isLabelVisible: unreadCount > 0,
                  label: Text('$unreadCount'),
                  backgroundColor: AppColors.error,
                  child: const Icon(
                    Icons.notifications_outlined,
                    color: AppColors.primaryGreenDark,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: 'Open profile',
                child: InkResponse(
                  onTap: () => StatefulNavigationShell.of(context).goBranch(4),
                  radius: 28,
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.primaryGreen,
                    child: Text(
                      initial,
                      style: AppTextStyles.titleLarge.copyWith(
                        color: AppColors.textOnPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          const SizedBox(height: 16),
          _buildSearchBar(context),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Search laws, rights and procedures',
      excludeSemantics: true,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        elevation: 6,
        shadowColor: Colors.black.withValues(alpha: 0.12),
        child: InkWell(
          onTap: () => context.push('/dashboard/legal-search'),
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.textSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Search laws, rights, procedures...',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textHint,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.tune, color: AppColors.primaryGreen),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAiCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: const Color(0xFF013D22),
        image: const DecorationImage(
          image: AssetImage('assets/images/home_header_bg.png'),
          fit: BoxFit.cover,
          alignment: Alignment.centerRight,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreenLight.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        size: 14,
                        color: Color(0xFFFFE8A0),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'AI Legal Assistant',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.textOnPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Know Your Rights.\nGet Legal Guidance.',
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: AppColors.textOnPrimary,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Ask anything about Pakistani laws and legal procedures.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textOnPrimary.withValues(alpha: 0.9),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () => context.push('/dashboard/ai-assistant'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFF2C94C),
                    foregroundColor: const Color(0xFF013D22),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline, size: 18),
                  label: const Text(
                    'Start AI Chat',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 22,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'Quick Actions',
              style: AppTextStyles.headlineSmall.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => context.push('/dashboard/legal-categories'),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.chevron_right, size: 18),
              label: const Text('Explore More'),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.space3),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 132,
          ),
          itemCount: _actions.length,
          itemBuilder: (context, index) =>
              _QuickActionCard(action: _actions[index]),
        ),
      ],
    );
  }

  Widget _buildUpdatesCard(BuildContext context, int unreadCount) {
    final hasUnread = unreadCount > 0;
    return Material(
      color: const Color(0xFF013D22),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: () => context.push('/profile/notifications'),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF075E3B),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.campaign_outlined,
                  color: const Color(0xFFF2C94C),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Latest Legal Updates',
                      style: AppTextStyles.titleMedium.copyWith(
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasUnread
                          ? '$unreadCount unread ${unreadCount == 1 ? 'notification' : 'notifications'} — tap to review.'
                          : 'Stay informed about new laws and policies.',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: const Color(0xFFBFE3CF),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

class QuickAction {
  const QuickAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.action});

  final QuickAction action;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${action.title}. ${action.subtitle}',
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFF013D22),
            image: const DecorationImage(
              image: AssetImage('assets/images/card_bg.png'),
              fit: BoxFit.cover,
              alignment: Alignment.bottomRight,
              opacity: 0.9,
            ),
            border: Border.all(
              color: const Color(0xFFD4A017).withValues(alpha: 0.45),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF013D22).withValues(alpha: 0.25),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: InkWell(
            onTap: () => context.push(action.route),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFFFE8A0), Color(0xFFD4A017)],
                          ),
                          border: Border.all(
                            color: const Color(0xFFFFE8A0),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFD4A017,
                              ).withValues(alpha: 0.45),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          action.icon,
                          color: const Color(0xFF013D22),
                          size: 26,
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Color(0xFFD4A017),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    action.title,
                    style: AppTextStyles.titleMedium.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    action.subtitle,
                    style: AppTextStyles.caption.copyWith(
                      color: const Color(0xFFBFE3CF),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
