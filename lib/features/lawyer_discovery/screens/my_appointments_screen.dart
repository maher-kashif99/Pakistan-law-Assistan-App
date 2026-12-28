import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

import '../../../models/index.dart';
import '../../../providers/app_providers.dart';

class MyAppointmentsScreen extends ConsumerStatefulWidget {
  const MyAppointmentsScreen({super.key});

  @override
  ConsumerState<MyAppointmentsScreen> createState() =>
      _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends ConsumerState<MyAppointmentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    final appointmentsAsync = ref.watch(userAppointmentsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Appointments', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Past'),
          ],
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textTertiary,
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/lawyers/book-appointment/any'),
            icon: const Icon(Icons.add),
            tooltip: 'Book New Appointment',
          ),
        ],
      ),
      body: appointmentsAsync.when(
        data: (appointments) {
          final upcoming = appointments
              .where(
                (a) =>
                    a.scheduledAt.isAfter(DateTime.now()) &&
                    a.status != AppointmentStatus.cancelled &&
                    a.status != AppointmentStatus.completed,
              )
              .toList();

          final past = appointments
              .where(
                (a) =>
                    a.scheduledAt.isBefore(DateTime.now()) ||
                    a.status == AppointmentStatus.cancelled ||
                    a.status == AppointmentStatus.completed,
              )
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildAppointmentsList(upcoming, isUpcoming: true),
              _buildAppointmentsList(past, isUpcoming: false),
            ],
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
                'Failed to load appointments',
                style: AppTextStyles.titleMedium,
              ),
              Text(
                error.toString(),
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: AppDimensions.space3),
              AppButton.primary(
                text: 'Retry',
                isFullWidth: false,
                onPressed: () => ref.refresh(userAppointmentsProvider),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/lawyers'),
        icon: const Icon(Icons.gavel),
        label: const Text('Find Lawyer'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  Widget _buildAppointmentsList(
    List<Appointment> appointments, {
    required bool isUpcoming,
  }) {
    if (appointments.isEmpty) {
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
                  isUpcoming ? Icons.event_busy : Icons.history,
                  size: 64,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                isUpcoming
                    ? 'No Upcoming Appointments'
                    : 'No Past Appointments',
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: AppDimensions.space2),
              Text(
                isUpcoming
                    ? 'Book a consultation with a lawyer'
                    : 'Your completed appointments will appear here',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
                textAlign: TextAlign.center,
              ),
              if (isUpcoming) ...[
                const SizedBox(height: AppDimensions.space4),
                AppButton.primary(
                  text: 'Find a Lawyer',
                  isFullWidth: false,
                  onPressed: () => context.push('/lawyers'),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      itemCount: appointments.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(
          bottom: index == appointments.length - 1 ? 0 : AppDimensions.space3,
        ),
        child: _AppointmentCard(
          appointment: appointments[index],
          isUpcoming: isUpcoming,
        ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final bool isUpcoming;

  const _AppointmentCard({required this.appointment, required this.isUpcoming});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/lawyers/profile/${appointment.lawyerId}'),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.softMint,
                child: Text(
                  appointment.lawyer?.name
                          .split(' ')
                          .map((n) => n[0])
                          .take(2)
                          .join() ??
                      'L',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.lawyer?.name ?? 'Lawyer',
                      style: AppTextStyles.titleMedium,
                    ),
                    Text(
                      appointment.lawyer?.specialization ??
                          'Legal Consultation',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(
                    appointment.status,
                  ).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusRound,
                  ),
                ),
                child: Text(
                  appointment.status.displayName,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: _getStatusColor(appointment.status),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space4),

          Row(
            children: [
              _InfoChip(
                icon: Icons.event_outlined,
                text: DateFormat(
                  'EEE, MMM d, yyyy',
                ).format(appointment.scheduledAt),
              ),
              const SizedBox(width: AppDimensions.space3),
              _InfoChip(
                icon: Icons.access_time_outlined,
                text: DateFormat('h:mm a').format(appointment.scheduledAt),
              ),
              const SizedBox(width: AppDimensions.space3),
              _InfoChip(
                icon: appointment.type.icon,
                text: appointment.type.displayName,
              ),
            ],
          ),

          if (appointment.subject != null &&
              appointment.subject!.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.space3),
            Text(
              appointment.subject!,
              style: AppTextStyles.bodyMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],

          const SizedBox(height: AppDimensions.space4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isUpcoming) ...[
                if (appointment.status == AppointmentStatus.confirmed ||
                    appointment.status == AppointmentStatus.pending) ...[
                  AppButton.outline(
                    text: 'Reschedule',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => _showRescheduleDialog(context),
                  ),
                  const SizedBox(width: AppDimensions.space2),
                  AppButton.outline(
                    text: 'Cancel',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => _showCancelDialog(context),
                    color: AppColors.error,
                  ),
                ],
                if (appointment.type == AppointmentType.videoCall &&
                    appointment.status == AppointmentStatus.confirmed) ...[
                  const SizedBox(width: AppDimensions.space2),
                  AppButton.primary(
                    text: 'Join Call',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => _joinVideoCall(context),
                  ),
                ],
              ] else ...[
                AppButton.outline(
                  text: 'Book Again',
                  isFullWidth: false,
                  size: ButtonSize.small,
                  onPressed: () => context.push(
                    '/lawyers/book-appointment/${appointment.lawyerId}',
                  ),
                ),
                const SizedBox(width: AppDimensions.space2),
                if (appointment.status == AppointmentStatus.completed) ...[
                  AppButton.outline(
                    text: 'Rate Lawyer',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Lawyer rating is temporarily unavailable.',
                        ),
                        duration: Duration(seconds: 3),
                      ),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _InfoChip({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.textTertiary),
          const SizedBox(width: 4),
          Text(
            text,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.pending:
        return AppColors.warning;
      case AppointmentStatus.confirmed:
        return AppColors.success;
      case AppointmentStatus.rescheduled:
        return AppColors.info;
      case AppointmentStatus.cancelled:
        return AppColors.error;
      case AppointmentStatus.completed:
        return AppColors.success;
      case AppointmentStatus.noShow:
        return AppColors.error;
    }
  }

  void _showRescheduleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Reschedule Appointment',
          style: AppTextStyles.headlineSmall,
        ),
        content: Text(
          'This feature will allow you to select a new date and time.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Cancel', style: AppTextStyles.link),
          ),
          AppButton.primary(
            text: 'Reschedule',
            isFullWidth: false,
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Cancel Appointment', style: AppTextStyles.headlineSmall),
        content: Text(
          'Are you sure you want to cancel this appointment?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Keep Appointment', style: AppTextStyles.link),
          ),
          AppButton.primary(
            text: 'Yes, Cancel',
            isFullWidth: false,
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Appointment cancelled')),
              );
            },
          ),
        ],
      ),
    );
  }

  void _joinVideoCall(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Joining video call...')));
  }
}
