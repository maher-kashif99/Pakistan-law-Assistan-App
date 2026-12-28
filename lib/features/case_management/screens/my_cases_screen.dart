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

class MyCasesScreen extends ConsumerStatefulWidget {
  const MyCasesScreen({super.key});

  @override
  ConsumerState<MyCasesScreen> createState() => _MyCasesScreenState();
}

class _MyCasesScreenState extends ConsumerState<MyCasesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final casesAsync = ref.watch(userCasesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Cases', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textTertiary,
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/cases/create'),
            icon: const Icon(Icons.add),
            tooltip: 'Create New Case',
          ),
        ],
      ),
      body: casesAsync.when(
        data: (cases) {
          final activeCases = cases
              .where(
                (c) =>
                    c.status == CaseStatus.active ||
                    c.status == CaseStatus.inProgress ||
                    c.status == CaseStatus.documentsPending ||
                    c.status == CaseStatus.awaitingHearing,
              )
              .toList();

          final completedCases = cases
              .where((c) => c.status == CaseStatus.completed)
              .toList();
          final cancelledCases = cases
              .where((c) => c.status == CaseStatus.cancelled)
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _buildCasesList(activeCases, CaseStatus.active),
              _buildCasesList(completedCases, CaseStatus.completed),
              _buildCasesList(cancelledCases, CaseStatus.cancelled),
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
              Text('Failed to load cases', style: AppTextStyles.titleMedium),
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
                onPressed: () => ref.refresh(userCasesProvider),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/cases/create'),
        icon: const Icon(Icons.add),
        label: const Text('New Case'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  Widget _buildCasesList(List<Case> cases, CaseStatus tabStatus) {
    if (cases.isEmpty) {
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
                  _getTabIcon(tabStatus),
                  size: 64,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: AppDimensions.space4),
              Text(
                _getTabEmptyTitle(tabStatus),
                style: AppTextStyles.headlineMedium,
              ),
              const SizedBox(height: AppDimensions.space2),
              Text(
                _getTabEmptyMessage(tabStatus),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              const SizedBox(height: AppDimensions.space4),
              AppButton.primary(
                text: 'Create New Case',
                isFullWidth: false,
                onPressed: () => context.push('/cases/create'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      itemCount: cases.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(
          bottom: index == cases.length - 1 ? 0 : AppDimensions.space3,
        ),
        child: _CaseCard(case_: cases[index]),
      ),
    );
  }

  IconData _getTabIcon(CaseStatus status) {
    switch (status) {
      case CaseStatus.active:
        return Icons.folder_outlined;
      case CaseStatus.completed:
        return Icons.check_circle_outline;
      case CaseStatus.cancelled:
        return Icons.cancel_outlined;
      default:
        return Icons.folder_outlined;
    }
  }

  String _getTabEmptyTitle(CaseStatus status) {
    switch (status) {
      case CaseStatus.active:
        return 'No Active Cases';
      case CaseStatus.completed:
        return 'No Completed Cases';
      case CaseStatus.cancelled:
        return 'No Cancelled Cases';
      default:
        return 'No Cases';
    }
  }

  String _getTabEmptyMessage(CaseStatus status) {
    switch (status) {
      case CaseStatus.active:
        return 'Create a new case to get started';
      case CaseStatus.completed:
        return 'Your completed cases will appear here';
      case CaseStatus.cancelled:
        return 'Cancelled cases will be listed here';
      default:
        return 'No cases found';
    }
  }
}

class _CaseCard extends StatelessWidget {
  final Case case_;

  const _CaseCard({required this.case_});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/cases/details/${case_.id}'),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.space2),
                decoration: BoxDecoration(
                  color: _getCaseTypeColor(case_.type).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                ),
                child: Icon(
                  _getCaseTypeIcon(case_.type),
                  color: _getCaseTypeColor(case_.type),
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
                            case_.title,
                            style: AppTextStyles.titleMedium,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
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
                    Text(
                      'Case #${case_.caseNumber}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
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
                _InfoChip(icon: Icons.gavel_outlined, text: case_.court!),
              const SizedBox(width: AppDimensions.space2),
              if (case_.city != null)
                _InfoChip(icon: Icons.location_on_outlined, text: case_.city!),
            ],
          ),

          if (case_.nextHearingDate != null) ...[
            const SizedBox(height: AppDimensions.space3),
            Container(
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: AppColors.infoLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.event_outlined,
                    color: AppColors.info,
                    size: 20,
                  ),
                  const SizedBox(width: AppDimensions.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Next Hearing',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.info,
                          ),
                        ),
                        Text(
                          DateFormat(
                            'EEEE, MMMM d, yyyy',
                          ).format(case_.nextHearingDate!),
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.info,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (case_.lawyer != null)
                    Text(
                      'Lawyer: ${case_.lawyer!.name}',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                ],
              ),
            ),
          ],

          if (case_.lawyer != null) ...[
            const SizedBox(height: AppDimensions.space3),
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.softMint,
                  child: Text(
                    case_.lawyer!.name
                        .split(' ')
                        .map((n) => n[0])
                        .take(2)
                        .join(),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primaryGreen,
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.space2),
                Text(
                  'Assigned: ${case_.lawyer!.name}',
                  style: AppTextStyles.bodySmall,
                ),
                const Spacer(),
                if (case_.status == CaseStatus.documentsPending)
                  AppButton.outline(
                    text: 'Upload Documents',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () =>
                        context.push('/cases/documents/${case_.id}'),
                  ),
              ],
            ),
          ],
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
}
