import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/index.dart';

class CaseDetailsScreen extends StatelessWidget {
  final String caseId;

  const CaseDetailsScreen({super.key, required this.caseId});

  @override
  Widget build(BuildContext context) {
    final case_ = _getMockCase(caseId);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Case #${case_.caseNumber}',
          style: AppTextStyles.headlineMedium,
        ),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit Case',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppDimensions.space2),
                        decoration: BoxDecoration(
                          color: _getCaseTypeColor(
                            case_.type,
                          ).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMedium,
                          ),
                        ),
                        child: Icon(
                          _getCaseTypeIcon(case_.type),
                          color: _getCaseTypeColor(case_.type),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.space3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(case_.title, style: AppTextStyles.titleMedium),
                            Text(
                              'Case #${case_.caseNumber}',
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
                          color: case_.status.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusRound,
                          ),
                        ),
                        child: Text(
                          case_.status.displayName,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: case_.status.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  Row(
                    children: [
                      _InfoChip(
                        icon: Icons.category_outlined,
                        text: case_.type.displayName,
                      ),
                      const SizedBox(width: AppDimensions.space2),
                      if (case_.court != null)
                        _InfoChip(
                          icon: Icons.gavel_outlined,
                          text: case_.court!,
                        ),
                      const SizedBox(width: AppDimensions.space2),
                      if (case_.city != null)
                        _InfoChip(
                          icon: Icons.location_on_outlined,
                          text: case_.city!,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            _buildSectionTitle('Case Information'),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  _DetailRow(label: 'Case Type', value: case_.type.displayName),
                  _DetailRow(
                    label: 'Court',
                    value: case_.court ?? 'Not specified',
                  ),
                  _DetailRow(
                    label: 'City',
                    value: case_.city ?? 'Not specified',
                  ),
                  _DetailRow(
                    label: 'Filing Date',
                    value: case_.filingDate != null
                        ? DateFormat('MMM d, yyyy').format(case_.filingDate!)
                        : 'Not set',
                  ),
                  _DetailRow(
                    label: 'Priority',
                    value: case_.priority?.displayName ?? 'Medium',
                  ),
                  _DetailRow(
                    label: 'Opposing Party',
                    value: case_.opposingParty ?? 'Not specified',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            if (case_.nextHearingDate != null) ...[
              _buildSectionTitle('Next Hearing'),
              AppCard(
                color: AppColors.infoLight,
                border: Border.all(
                  color: AppColors.info.withValues(alpha: 0.3),
                ),
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.event_outlined,
                      color: AppColors.info,
                      size: 28,
                    ),
                    const SizedBox(width: AppDimensions.space4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Next Hearing Scheduled',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.info,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat(
                              'EEEE, MMMM d, yyyy \'at\' h:mm a',
                            ).format(case_.nextHearingDate!),
                            style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.info,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppButton.primary(
                      text: 'Add to Calendar',
                      isFullWidth: false,
                      size: ButtonSize.small,
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppDimensions.space5),

            if (case_.lawyer != null) ...[
              _buildSectionTitle('Assigned Lawyer'),
              AppCard(
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.softMint,
                      child: Text(
                        case_.lawyer!.name
                            .split(' ')
                            .map((n) => n[0])
                            .take(2)
                            .join(),
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            case_.lawyer!.name,
                            style: AppTextStyles.titleMedium,
                          ),
                          Text(
                            case_.lawyer!.specialization,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        AppButton.outline(
                          text: 'Message',
                          isFullWidth: false,
                          size: ButtonSize.small,
                          onPressed: () =>
                              context.push('/chat/${case_.lawyerId}'),
                        ),
                        const SizedBox(height: AppDimensions.space2),
                        AppButton.primary(
                          text: 'Call',
                          isFullWidth: false,
                          size: ButtonSize.small,
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: AppDimensions.space5),

            _buildSectionTitle('Case Timeline'),
            ...case_.hearings
                    ?.map(
                      (hearing) => _TimelineItem(
                        date: hearing.date,
                        title: 'Hearing at ${hearing.court}',
                        subtitle: 'Judge: ${hearing.judge}',
                        status: hearing.status ?? HearingStatus.scheduled,
                        isLast: hearing == case_.hearings!.last,
                      ),
                    )
                    .toList() ??
                [
                  _TimelineItem(
                    date: case_.filingDate ?? DateTime.now(),
                    title: 'Case Filed',
                    subtitle: 'Case registered in ${case_.court ?? 'court'}',
                    status: HearingStatus.scheduled,
                    isLast: false,
                  ),
                ],
            const SizedBox(height: AppDimensions.space5),

            _buildSectionTitle('Quick Actions'),
            Row(
              children: [
                Expanded(
                  child: AppButton.outline(
                    text: 'View Documents',
                    onPressed: () => context.push('/cases/documents/$caseId'),
                    leadingIcon: const Icon(Icons.folder_outlined),
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: AppButton.primary(
                    text: 'Book Appointment',
                    onPressed: () => context.push(
                      '/lawyers/book-appointment/${case_.lawyerId}',
                    ),
                    leadingIcon: const Icon(Icons.calendar_month),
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: Text(title, style: AppTextStyles.titleMedium),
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

  Widget _DetailRow({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(value, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }

  Color _getCaseTypeColor(CaseType type) {
    switch (type) {
      case CaseType.criminal:
        return AppColors.error;
      case CaseType.civil:
        return AppColors.primaryGreen;
      case CaseType.family:
        return AppColors.info;
      case CaseType.property:
        return AppColors.warning;
      case CaseType.tax:
        return AppColors.goldAccent;
      case CaseType.corporate:
        return AppColors.success;
      case CaseType.labour:
        return const Color(0xFF7C3AED);
      case CaseType.constitutional:
        return AppColors.textTertiary;
      case CaseType.cyberCrime:
        return const Color(0xFFEC4899);
      case CaseType.other:
        return AppColors.textTertiary;
    }
  }

  IconData _getCaseTypeIcon(CaseType type) {
    switch (type) {
      case CaseType.criminal:
        return Icons.shield;
      case CaseType.civil:
        return Icons.gavel;
      case CaseType.family:
        return Icons.family_restroom;
      case CaseType.property:
        return Icons.home;
      case CaseType.tax:
        return Icons.receipt;
      case CaseType.corporate:
        return Icons.business;
      case CaseType.labour:
        return Icons.work;
      case CaseType.constitutional:
        return Icons.balance;
      case CaseType.cyberCrime:
        return Icons.computer;
      case CaseType.other:
        return Icons.folder;
    }
  }

  Case _getMockCase(String id) {
    return Case(
      id: id,
      caseNumber: '00124',
      title: 'Property Dispute - Gulberg Lahore',
      type: CaseType.property,
      status: CaseStatus.inProgress,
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
        specialization: 'Property, Civil, Revenue',
        yearsOfExperience: 25,
        consultationFee: 15000,
        rating: 4.9,
        reviewCount: 127,
        isVerified: true,
        isAvailable: true,
      ),
      court: 'Lahore High Court',
      city: 'Lahore',
      description:
          'Dispute over commercial property ownership in Gulberg area. Opposing party claims adverse possession.',
      opposingParty: 'M/s ABC Developers',
      filingDate: DateTime.now().subtract(const Duration(days: 60)),
      nextHearingDate: DateTime.now()
          .add(const Duration(days: 14))
          .copyWith(hour: 10, minute: 30),
      priority: PriorityLevel.high,
      hearings: [
        CaseHearing(
          id: 'h1',
          caseId: id,
          date: DateTime.now().subtract(const Duration(days: 30)),
          court: 'Lahore High Court',
          judge: 'Justice Muhammad Ali',
          status: HearingStatus.completed,
          outcome: 'Adjourned for evidence submission',
        ),
        CaseHearing(
          id: 'h2',
          caseId: id,
          date: DateTime.now()
              .add(const Duration(days: 14))
              .copyWith(hour: 10, minute: 30),
          court: 'Lahore High Court',
          judge: 'Justice Muhammad Ali',
          status: HearingStatus.scheduled,
        ),
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 60)),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final DateTime date;
  final String title;
  final String subtitle;
  final HearingStatus status;
  final bool isLast;

  const _TimelineItem({
    required this.date,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    IconData statusIcon;
    switch (status) {
      case HearingStatus.completed:
        statusColor = AppColors.success;
        statusIcon = Icons.check_circle;
        break;
      case HearingStatus.scheduled:
        statusColor = AppColors.info;
        statusIcon = Icons.schedule;
        break;
      case HearingStatus.adjourned:
        statusColor = AppColors.warning;
        statusIcon = Icons.hourglass_empty;
        break;
      case HearingStatus.cancelled:
        statusColor = AppColors.error;
        statusIcon = Icons.cancel;
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: statusColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(statusIcon, color: Colors.white, size: 14),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.divider,
                    margin: const EdgeInsets.only(top: 4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppDimensions.space4),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        DateFormat('MMM d, yyyy').format(date),
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.space3),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusRound,
                          ),
                        ),
                        child: Text(
                          _getStatusLabel(status),
                          style: AppTextStyles.labelSmall.copyWith(
                            color: statusColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(title, style: AppTextStyles.bodyMedium),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusLabel(HearingStatus status) {
    switch (status) {
      case HearingStatus.completed:
        return 'Completed';
      case HearingStatus.scheduled:
        return 'Scheduled';
      case HearingStatus.adjourned:
        return 'Adjourned';
      case HearingStatus.cancelled:
        return 'Cancelled';
    }
  }
}
