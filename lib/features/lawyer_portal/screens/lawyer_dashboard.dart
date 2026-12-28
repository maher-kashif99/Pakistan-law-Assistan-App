import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/modern_avatar.dart';
import '../../../models/appointment.dart';
import '../../../providers/app_providers.dart';

class LawyerDashboard extends ConsumerStatefulWidget {
  final StatefulNavigationShell navigationShell;

  const LawyerDashboard({super.key, required this.navigationShell});

  @override
  ConsumerState<LawyerDashboard> createState() => _LawyerDashboardState();
}

class _LawyerDashboardState extends ConsumerState<LawyerDashboard> {
  bool _isAvailable = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: widget.navigationShell,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          border: Border(top: BorderSide(color: AppColors.divider, width: 1)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: widget.navigationShell.currentIndex,
          onDestinationSelected: (index) =>
              widget.navigationShell.goBranch(index),
          height: 68,
          indicatorColor: const Color(0xFFF2C94C),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            _Destination(
              icon: Icons.home_outlined,
              selectedIcon: Icons.home,
              label: 'Home',
              index: 0,
              currentIndex: widget.navigationShell.currentIndex,
            ),
            _Destination(
              icon: Icons.folder_outlined,
              selectedIcon: Icons.folder,
              label: 'Cases',
              index: 1,
              currentIndex: widget.navigationShell.currentIndex,
            ),
            _Destination(
              icon: Icons.calendar_month_outlined,
              selectedIcon: Icons.calendar_month,
              label: 'Appointments',
              index: 2,
              currentIndex: widget.navigationShell.currentIndex,
            ),
            _Destination(
              icon: Icons.people_outline,
              selectedIcon: Icons.people,
              label: 'Clients',
              index: 3,
              currentIndex: widget.navigationShell.currentIndex,
            ),
            _Destination(
              icon: Icons.smart_toy_outlined,
              selectedIcon: Icons.smart_toy,
              label: 'AI Assistant',
              index: 4,
              currentIndex: widget.navigationShell.currentIndex,
            ),
            _Destination(
              icon: Icons.person_outline,
              selectedIcon: Icons.person,
              label: 'Profile',
              index: 5,
              currentIndex: widget.navigationShell.currentIndex,
            ),
          ],
        ),
      ),
    );
  }
}

class _Destination extends NavigationDestination {
  _Destination({
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
    required int currentIndex,
  }) : super(
         icon: Icon(
           icon,
           color: index == currentIndex
               ? AppColors.primaryGreen
               : AppColors.textTertiary,
           size: 24,
         ),
         selectedIcon: Icon(
           selectedIcon,
           color: AppColors.primaryGreen,
           size: 24,
         ),
         label: label,
       );
}

class LawyerHomeScreen extends ConsumerStatefulWidget {
  const LawyerHomeScreen({super.key});

  @override
  ConsumerState<LawyerHomeScreen> createState() => _LawyerHomeScreenState();
}

class _LawyerHomeScreenState extends ConsumerState<LawyerHomeScreen> {
  bool _isAvailable = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: false,
            floating: true,
            snap: true,
            backgroundColor: const Color(0xFF013D22),
            foregroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            flexibleSpace: const DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/home_flag_bg.png'),
                  fit: BoxFit.cover,
                  alignment: Alignment.centerRight,
                ),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome back, Counselor',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Here\'s your practice overview',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFFBFE3CF),
                    height: 1.4,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                onPressed: () => context.push('/lawyer/profile'),
                icon: const Icon(
                  Icons.person_outline,
                  color: Color(0xFFF2C94C),
                ),
              ),
              const SizedBox(width: AppDimensions.space2),
              Switch(
                value: _isAvailable,
                onChanged: (value) {
                  setState(() => _isAvailable = value);
                  ref.read(authProvider.notifier).setAvailability(value);
                },
                activeColor: Colors.white,
                activeTrackColor: const Color(0xFFD4A017),
                inactiveTrackColor: AppColors.divider,
              ),
              const SizedBox(width: AppDimensions.space4),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(
              AppDimensions.screenPaddingHorizontal,
            ),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Availability Status
                  GlassCard(
                    padding: const EdgeInsets.all(20),
                    borderRadius: AppDimensions.radiusXLarge,
                    backgroundColor: const Color(0xFF013D22),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _isAvailable
                                ? AppColors.successLight
                                : AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusMedium,
                            ),
                          ),
                          child: Icon(
                            _isAvailable
                                ? Icons.check_circle
                                : Icons.pause_circle,
                            color: _isAvailable
                                ? AppColors.success
                                : AppColors.textTertiary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Availability Status',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _isAvailable
                                    ? 'Available for new consultations'
                                    : 'Currently unavailable',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFFBFE3CF),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _isAvailable,
                          onChanged: (value) {
                            setState(() => _isAvailable = value);
                            ref
                                .read(authProvider.notifier)
                                .setAvailability(value);
                          },
                          activeColor: Colors.white,
                          activeTrackColor: const Color(0xFFD4A017),
                          inactiveTrackColor: AppColors.divider,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Today's Overview
                  const Text(
                    "Today's Overview",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      _StatCard(
                        title: 'Active Cases',
                        value: '12',
                        icon: Icons.folder,
                        color: AppColors.primaryGreen,
                        onTap: () => context.push('/lawyer/cases'),
                      ),
                      _StatCard(
                        title: "Today's Appointments",
                        value: '4',
                        icon: Icons.calendar_month,
                        color: AppColors.info,
                        onTap: () => context.push('/lawyer/appointments'),
                      ),
                      _StatCard(
                        title: 'New Requests',
                        value: '3',
                        icon: Icons.person_add,
                        color: AppColors.warning,
                        onTap: () => context.push('/lawyer/clients'),
                      ),
                      _StatCard(
                        title: 'Monthly Earnings',
                        value: 'PKR 185,000',
                        icon: Icons.attach_money,
                        color: AppColors.success,
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'This action needs a connected backend and is not available in the offline demo.',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Today's Schedule
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Today's Schedule (sample)",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/lawyer/appointments'),
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.primaryGreen,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildScheduleList(),
                  const SizedBox(height: 24),

                  // Upcoming Hearings
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Upcoming Hearings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/lawyer/cases'),
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.primaryGreen,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildHearingsList(),
                  const SizedBox(height: 24),

                  // New Client Requests
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'New Client Requests',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/lawyer/clients'),
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.primaryGreen,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildClientRequests(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleList() {
    final appointments = [
      _MockAppointment(
        time: '09:00 AM',
        client: 'Muhammad Ali',
        type: AppointmentType.videoCall,
        subject: 'Property dispute consultation',
      ),
      _MockAppointment(
        time: '11:30 AM',
        client: 'Sarah Khan',
        type: AppointmentType.officeVisit,
        subject: 'Divorce proceedings',
      ),
      _MockAppointment(
        time: '02:00 PM',
        client: 'Ahmed Raza',
        type: AppointmentType.phoneCall,
        subject: 'Criminal bail discussion',
      ),
      _MockAppointment(
        time: '04:30 PM',
        client: 'Fatima Hassan',
        type: AppointmentType.videoCall,
        subject: 'Contract review',
      ),
    ];

    return Column(
      children: appointments
          .map(
            (apt) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                borderRadius: AppDimensions.radiusLarge,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: apt.type == AppointmentType.videoCall
                            ? AppColors.infoLight
                            : (apt.type == AppointmentType.officeVisit
                                  ? AppColors.successLight
                                  : AppColors.warningLight),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusMedium,
                        ),
                      ),
                      child: Icon(
                        apt.type.icon,
                        color: apt.type == AppointmentType.videoCall
                            ? AppColors.info
                            : (apt.type == AppointmentType.officeVisit
                                  ? AppColors.success
                                  : AppColors.warning),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                apt.time,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.softMint,
                                  borderRadius: BorderRadius.circular(
                                    AppDimensions.radiusRound,
                                  ),
                                ),
                                child: Text(
                                  apt.type.displayName,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primaryGreen,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            apt.client,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            apt.subject,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textTertiary,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppButton.outline(
                          text: 'Details',
                          isFullWidth: false,
                          size: ButtonSize.small,
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'This action needs a connected backend and is not available in the offline demo.',
                                  ),
                                ),
                              ),
                        ),
                        const SizedBox(width: 8),
                        if (apt.type == AppointmentType.videoCall)
                          AppButton.primary(
                            text: 'Join',
                            isFullWidth: false,
                            size: ButtonSize.small,
                            onPressed: () =>
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'This action needs a connected backend and is not available in the offline demo.',
                                    ),
                                  ),
                                ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildHearingsList() {
    final hearings = [
      _MockHearing(
        date: 'Tomorrow',
        court: 'Lahore High Court',
        caseTitle: 'Property Dispute #00124',
        time: '10:30 AM',
      ),
      _MockHearing(
        date: 'Oct 25',
        court: 'District Court Islamabad',
        caseTitle: 'Contract Breach #00156',
        time: '09:00 AM',
      ),
      _MockHearing(
        date: 'Oct 28',
        court: 'Supreme Court',
        caseTitle: 'Constitutional Petition #00201',
        time: '11:00 AM',
      ),
    ];

    return Column(
      children: hearings
          .map(
            (h) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                borderRadius: AppDimensions.radiusLarge,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.infoLight,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusMedium,
                        ),
                      ),
                      child: const Icon(
                        Icons.gavel,
                        color: AppColors.info,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            h.caseTitle,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${h.date} at ${h.time}',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textTertiary,
                              height: 1.4,
                            ),
                          ),
                          Text(
                            h.court,
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppButton.outline(
                      text: 'Prepare',
                      isFullWidth: false,
                      size: ButtonSize.small,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'This action needs a connected backend and is not available in the offline demo.',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildClientRequests() {
    final requests = [
      _MockClientRequest(
        name: 'Usman Ghani',
        caseType: 'Family Law',
        message: 'Need consultation for child custody',
        time: '2 hours ago',
      ),
      _MockClientRequest(
        name: 'Ayesha Malik',
        caseType: 'Property',
        message: 'Property inheritance dispute',
        time: '5 hours ago',
      ),
      _MockClientRequest(
        name: 'Bilal Ahmed',
        caseType: 'Criminal',
        message: 'Bail application needed urgently',
        time: '1 day ago',
      ),
    ];

    return Column(
      children: requests
          .map(
            (req) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                borderRadius: AppDimensions.radiusLarge,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        ModernAvatar(
                          radius: 20,
                          backgroundColor: AppColors.softMint,
                          child: Text(
                            req.name[0],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    req.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.warningLight,
                                      borderRadius: BorderRadius.circular(
                                        AppDimensions.radiusRound,
                                      ),
                                    ),
                                    child: Text(
                                      req.caseType,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.warning,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                req.message,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textTertiary,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          req.time,
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AppButton.outline(
                          text: 'Decline',
                          isFullWidth: false,
                          size: ButtonSize.small,
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'This action needs a connected backend and is not available in the offline demo.',
                                  ),
                                ),
                              ),
                          color: AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        AppButton.primary(
                          text: 'Accept',
                          isFullWidth: false,
                          size: ButtonSize.small,
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'This action needs a connected backend and is not available in the offline demo.',
                                  ),
                                ),
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      child: Ink(
        decoration: BoxDecoration(
          color: const Color(0xFF013D22),
          image: const DecorationImage(
            image: AssetImage('assets/images/card_bg.png'),
            fit: BoxFit.cover,
            alignment: Alignment.bottomRight,
            opacity: 0.9,
          ),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          border: Border.all(
            color: const Color(0xFFD4A017).withValues(alpha: 0.45),
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFE8A0), Color(0xFFD4A017)],
                        ),
                      ),
                      child: Icon(
                        icon,
                        color: const Color(0xFF013D22),
                        size: 19,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF2C94C),
                    letterSpacing: -0.5,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MockAppointment {
  final String time;
  final String client;
  final AppointmentType type;
  final String subject;

  _MockAppointment({
    required this.time,
    required this.client,
    required this.type,
    required this.subject,
  });
}

class _MockHearing {
  final String date;
  final String court;
  final String caseTitle;
  final String time;

  _MockHearing({
    required this.date,
    required this.court,
    required this.caseTitle,
    required this.time,
  });
}

class _MockClientRequest {
  final String name;
  final String caseType;
  final String message;
  final String time;

  _MockClientRequest({
    required this.name,
    required this.caseType,
    required this.message,
    required this.time,
  });
}
