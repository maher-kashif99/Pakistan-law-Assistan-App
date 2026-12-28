import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/case.dart';

class LawyerCasesScreen extends ConsumerStatefulWidget {
  const LawyerCasesScreen({super.key});

  @override
  ConsumerState<LawyerCasesScreen> createState() => _LawyerCasesScreenState();
}

class _LawyerCasesScreenState extends ConsumerState<LawyerCasesScreen>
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
            Tab(text: 'Pending'),
            Tab(text: 'Completed'),
          ],
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textTertiary,
        ),
        actions: [
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            icon: const Icon(Icons.search),
            tooltip: 'Search Cases',
          ),
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filter',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCasesList(_getActiveCases()),
          _buildCasesList(_getPendingCases()),
          _buildCasesList(_getCompletedCases()),
        ],
      ),
    );
  }

  Widget _buildCasesList(List<_LawyerCase> cases) {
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
                  Icons.folder_open,
                  size: 64,
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: AppDimensions.space4),
              Text('No Cases', style: AppTextStyles.headlineMedium),
              const SizedBox(height: AppDimensions.space2),
              Text(
                'Cases will appear here when assigned',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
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
        child: _LawyerCaseCard(case_: cases[index]),
      ),
    );
  }

  List<_LawyerCase> _getActiveCases() {
    return [
      _LawyerCase(
        id: '1',
        caseNumber: '00124',
        clientName: 'Muhammad Ali',
        type: CaseType.property,
        status: CaseStatus.inProgress,
        nextHearing: DateTime.now()
            .add(const Duration(days: 14))
            .copyWith(hour: 10, minute: 30),
        court: 'Lahore High Court',
      ),
      _LawyerCase(
        id: '2',
        caseNumber: '00156',
        clientName: 'Sarah Khan',
        type: CaseType.family,
        status: CaseStatus.documentsPending,
        nextHearing: DateTime.now()
            .add(const Duration(days: 7))
            .copyWith(hour: 9, minute: 0),
        court: 'Family Court Lahore',
      ),
      _LawyerCase(
        id: '3',
        caseNumber: '00201',
        clientName: 'Ahmed Raza',
        type: CaseType.constitutional,
        status: CaseStatus.active,
        nextHearing: DateTime.now()
            .add(const Duration(days: 30))
            .copyWith(hour: 11, minute: 0),
        court: 'Supreme Court',
      ),
    ];
  }

  List<_LawyerCase> _getPendingCases() {
    return [
      _LawyerCase(
        id: '4',
        caseNumber: '00234',
        clientName: 'Fatima Hassan',
        type: CaseType.civil,
        status: CaseStatus.awaitingHearing,
        nextHearing: DateTime.now()
            .add(const Duration(days: 60))
            .copyWith(hour: 10, minute: 0),
        court: 'District Court Islamabad',
      ),
    ];
  }

  List<_LawyerCase> _getCompletedCases() {
    return [
      _LawyerCase(
        id: '5',
        caseNumber: '00089',
        clientName: 'Usman Ghani',
        type: CaseType.criminal,
        status: CaseStatus.completed,
        nextHearing: null,
        court: 'Sessions Court Karachi',
      ),
      _LawyerCase(
        id: '6',
        caseNumber: '00045',
        clientName: 'Ayesha Malik',
        type: CaseType.tax,
        status: CaseStatus.completed,
        nextHearing: null,
        court: 'Tax Tribunal Lahore',
      ),
    ];
  }
}

class _LawyerCase {
  final String id;
  final String caseNumber;
  final String clientName;
  final CaseType type;
  final CaseStatus status;
  final DateTime? nextHearing;
  final String court;

  _LawyerCase({
    required this.id,
    required this.caseNumber,
    required this.clientName,
    required this.type,
    required this.status,
    this.nextHearing,
    required this.court,
  });
}

class _LawyerCaseCard extends StatelessWidget {
  final _LawyerCase case_;

  const _LawyerCaseCard({required this.case_});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/lawyer/cases/details/${case_.id}'),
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
                            case_.clientName,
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
                      'Case #${case_.caseNumber} • ${case_.type.displayName}',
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
              _InfoChip(icon: Icons.gavel_outlined, text: case_.court),
              const SizedBox(width: AppDimensions.space2),
              if (case_.nextHearing != null)
                _InfoChip(
                  icon: Icons.event_outlined,
                  text: DateFormat('MMM d, yyyy').format(case_.nextHearing!),
                ),
            ],
          ),

          const SizedBox(height: AppDimensions.space4),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (case_.status == CaseStatus.documentsPending) ...[
                AppButton.outline(
                  text: 'Request Docs',
                  isFullWidth: false,
                  size: ButtonSize.small,
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                ),
                const SizedBox(width: AppDimensions.space2),
              ],
              if (case_.nextHearing != null) ...[
                AppButton.outline(
                  text: 'Add Hearing Notes',
                  isFullWidth: false,
                  size: ButtonSize.small,
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                ),
                const SizedBox(width: AppDimensions.space2),
              ],
              AppButton.primary(
                text: 'View Details',
                isFullWidth: false,
                size: ButtonSize.small,
                onPressed: () =>
                    context.push('/lawyer/cases/details/${case_.id}'),
              ),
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
