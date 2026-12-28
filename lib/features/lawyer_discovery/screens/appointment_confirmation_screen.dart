import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/index.dart';

class AppointmentConfirmationScreen extends StatelessWidget {
  final Appointment? appointment;

  const AppointmentConfirmationScreen({super.key, this.appointment});

  @override
  Widget build(BuildContext context) {
    final apt = appointment ?? _getMockAppointment();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Booking Confirmed', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.successLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      color: AppColors.success,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space4),
                  Text(
                    'Appointment Confirmed!',
                    style: AppTextStyles.displaySmall.copyWith(
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space2),
                  Text(
                    'Your consultation has been scheduled successfully.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textTertiary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space6),

            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.space3),
                        decoration: BoxDecoration(
                          color: AppColors.softMint,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMedium,
                          ),
                        ),
                        child: Icon(
                          apt.type.icon,
                          color: AppColors.primaryGreen,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.space3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Consultation Details',
                              style: AppTextStyles.titleMedium,
                            ),
                            Text(
                              apt.type.displayName,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.successLight,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusRound,
                          ),
                        ),
                        child: Text(
                          apt.status.displayName,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space4),
                  const Divider(),
                  const SizedBox(height: AppDimensions.space3),

                  _DetailRow(
                    icon: Icons.person_outline,
                    label: 'Lawyer',
                    value: apt.lawyer?.name ?? 'Barrister Ahmed Hassan',
                  ),
                  _DetailRow(
                    icon: Icons.event_outlined,
                    label: 'Date',
                    value: DateFormat(
                      'EEEE, MMMM d, yyyy',
                    ).format(apt.scheduledAt),
                  ),
                  _DetailRow(
                    icon: Icons.access_time_outlined,
                    label: 'Time',
                    value: DateFormat('h:mm a').format(apt.scheduledAt),
                  ),
                  _DetailRow(
                    icon: Icons.schedule_outlined,
                    label: 'Duration',
                    value: '${apt.duration.inMinutes} minutes',
                  ),

                  if (apt.type == AppointmentType.officeVisit) ...[
                    _DetailRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location',
                      value: apt.location ?? 'Office address will be shared',
                    ),
                  ] else if (apt.type == AppointmentType.videoCall) ...[
                    _DetailRow(
                      icon: Icons.videocam_outlined,
                      label: 'Meeting Link',
                      value:
                          apt.meetingLink ?? 'Link will be sent 1 hour before',
                    ),
                  ] else ...[
                    _DetailRow(
                      icon: Icons.phone_outlined,
                      label: 'Call',
                      value: 'Lawyer will call you at the scheduled time',
                    ),
                  ],

                  if (apt.subject != null && apt.subject!.isNotEmpty) ...[
                    _DetailRow(
                      icon: Icons.notes_outlined,
                      label: 'Subject',
                      value: apt.subject!,
                    ),
                  ],

                  _DetailRow(
                    icon: Icons.attach_money_outlined,
                    label: 'Fee Paid',
                    value: 'PKR ${apt.fee?.toStringAsFixed(0) ?? '0'}',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            AppCard(
              color: AppColors.infoLight,
              border: Border.all(color: AppColors.info.withValues(alpha: 0.3)),
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.notifications_active,
                    color: AppColors.info,
                    size: 24,
                  ),
                  const SizedBox(width: AppDimensions.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reminders',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.info,
                          ),
                        ),
                        const SizedBox(height: AppDimensions.space2),
                        Text(
                          'You will receive notifications:\n• 1 day before the appointment\n• 1 hour before the appointment',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.info,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Row(
              children: [
                Expanded(
                  child: AppButton.outline(
                    text: 'Add to Calendar',
                    onPressed: () => _addToCalendar(context, apt),
                    leadingIcon: const Icon(Icons.calendar_month),
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: AppButton.primary(
                    text: 'Share Details',
                    onPressed: () => _shareAppointment(context, apt),
                    leadingIcon: const Icon(Icons.share),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space3),
            Row(
              children: [
                Expanded(
                  child: AppButton.outline(
                    text: 'View My Appointments',
                    onPressed: () => context.go('/lawyers/my-appointments'),
                    isFullWidth: true,
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: AppButton.primary(
                    text: 'Go to Home',
                    onPressed: () => context.go('/dashboard'),
                    isFullWidth: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  void _addToCalendar(BuildContext context, Appointment apt) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Calendar event created!')));
  }

  void _shareAppointment(BuildContext context, Appointment apt) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Appointment details shared!')),
    );
  }

  Appointment _getMockAppointment() {
    return Appointment(
      id: 'apt_123',
      clientId: 'user_1',
      lawyerId: 'lawyer_1',
      lawyer: Lawyer(
        id: 'lawyer_1',
        user: User(
          id: 'user_1',
          email: '',
          fullName: 'Barrister Ahmed Hassan',
          phoneNumber: '',
          role: UserRole.lawyer,
        ),
        specialization: 'Constitutional, Civil, Corporate',
        yearsOfExperience: 25,
        consultationFee: 15000,
        rating: 4.9,
        reviewCount: 127,
        isVerified: true,
        isAvailable: true,
      ),
      scheduledAt: DateTime.now()
          .add(const Duration(days: 2))
          .copyWith(hour: 14, minute: 30),
      duration: const Duration(minutes: 45),
      type: AppointmentType.videoCall,
      status: AppointmentStatus.confirmed,
      subject: 'Property dispute consultation',
      fee: 15000,
      createdAt: DateTime.now(),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: AppDimensions.iconMedium,
            color: AppColors.primaryGreen,
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                Text(value, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
