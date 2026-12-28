import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/case.dart';

class LawyerClientsScreen extends ConsumerStatefulWidget {
  const LawyerClientsScreen({super.key});

  @override
  ConsumerState<LawyerClientsScreen> createState() => _LawyerClientsScreenState();
}

class _LawyerClientsScreenState extends ConsumerState<LawyerClientsScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Clients', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            child: TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              cursorColor: AppColors.primaryGreen,
                            controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search clients...',
                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryGreen),
                filled: true,
                fillColor: AppColors.cardBackground,
                contentPadding: const EdgeInsets.symmetric(horizontal: AppDimensions.space4, vertical: AppDimensions.space3),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.space3),

          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingHorizontal),
              children: ['All', 'Active', 'Pending', 'Past'].map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: AppDimensions.space2),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                    selectedColor: AppColors.softMint,
                    checkmarkColor: AppColors.primaryGreen,
                    backgroundColor: AppColors.cardBackground,
                    side: BorderSide(color: isSelected ? AppColors.primaryGreen : AppColors.borderLight),
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primaryGreen : AppColors.textPrimary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppDimensions.space3),

          Expanded(
            child: _buildClientsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildClientsList() {
    final clients = _getMockClients();
    final filtered = _selectedFilter == 'All'
        ? clients
        : clients.where((c) => c.status == _selectedFilter).toList();

    if (filtered.isEmpty) {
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
                child: Icon(Icons.people_outline, size: 64, color: AppColors.primaryGreen),
              ),
              const SizedBox(height: AppDimensions.space4),
              Text('No Clients Found', style: AppTextStyles.headlineMedium),
              const SizedBox(height: AppDimensions.space2),
              Text(
                _selectedFilter == 'All'
                    ? 'No clients yet. Accept consultation requests to build your client base.'
                    : 'No ${_selectedFilter.toLowerCase()} clients.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        )
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      itemCount: filtered.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: index == filtered.length - 1 ? 0 : AppDimensions.space3),
        child: _ClientCard(client: filtered[index]),
      ),
    );
  }

  List<_LawyerClient> _getMockClients() {
    return [
      _LawyerClient(
        id: '1',
        name: 'Muhammad Ali',
        phone: '+92 300 1234567',
        email: 'muhammad.ali@email.com',
        casesCount: 3,
        status: 'Active',
        lastActivity: DateTime.now().subtract(const Duration(days: 2)),
        cases: [
          _ClientCase(caseNumber: '00124', type: CaseType.property, status: CaseStatus.inProgress),
          _ClientCase(caseNumber: '00178', type: CaseType.civil, status: CaseStatus.documentsPending),
        ],
      ),
      _LawyerClient(
        id: '2',
        name: 'Sarah Khan',
        phone: '+92 321 9876543',
        email: 'sarah.khan@email.com',
        casesCount: 1,
        status: 'Active',
        lastActivity: DateTime.now().subtract(const Duration(days: 5)),
        cases: [
          _ClientCase(caseNumber: '00156', type: CaseType.family, status: CaseStatus.inProgress),
        ],
      ),
      _LawyerClient(
        id: '3',
        name: 'Ahmed Raza',
        phone: '+92 333 5555555',
        email: 'ahmed.raza@email.com',
        casesCount: 2,
        status: 'Pending',
        lastActivity: DateTime.now().subtract(const Duration(days: 10)),
        cases: [
          _ClientCase(caseNumber: '00201', type: CaseType.constitutional, status: CaseStatus.active),
        ],
      ),
      _LawyerClient(
        id: '4',
        name: 'Fatima Hassan',
        phone: '+92 345 7777777',
        email: 'fatima.hassan@email.com',
        casesCount: 1,
        status: 'Active',
        lastActivity: DateTime.now().subtract(const Duration(days: 1)),
        cases: [
          _ClientCase(caseNumber: '00234', type: CaseType.civil, status: CaseStatus.awaitingHearing),
        ],
      ),
      _LawyerClient(
        id: '5',
        name: 'Usman Ghani',
        phone: '+92 300 1111111',
        email: 'usman.ghani@email.com',
        casesCount: 1,
        status: 'Past',
        lastActivity: DateTime.now().subtract(const Duration(days: 90)),
        cases: [
          _ClientCase(caseNumber: '00089', type: CaseType.criminal, status: CaseStatus.completed),
        ],
      ),
    ];
  }
}

class _LawyerClient {
  final String id;
  final String name;
  final String phone;
  final String email;
  final int casesCount;
  final String status;
  final DateTime lastActivity;
  final List<_ClientCase> cases;

  _LawyerClient({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.casesCount,
    required this.status,
    required this.lastActivity,
    required this.cases,
  });
}

class _ClientCase {
  final String caseNumber;
  final CaseType type;
  final CaseStatus status;

  _ClientCase({
    required this.caseNumber,
    required this.type,
    required this.status,
  });
}

class _ClientCard extends StatelessWidget {
  final _LawyerClient client;

  const _ClientCard({required this.client});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => _showClientDetail(context),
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
                  client.name[0],
                  style: AppTextStyles.titleMedium.copyWith(color: AppColors.primaryGreen),
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(client.name, style: AppTextStyles.titleMedium),
                        const SizedBox(width: AppDimensions.space3),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: _getStatusColor(client.status).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                          ),
                          child: Text(
                            client.status,
                            style: AppTextStyles.labelSmall.copyWith(color: _getStatusColor(client.status)),
                          ),
                        ),
                      ],
                    ),
                    Text('${client.casesCount} case${client.casesCount > 1 ? 's' : ''}', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
                  ],
                ),
              ),
              Text(
                _formatLastActivity(client.lastActivity),
                style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space3),

          if (client.cases.isNotEmpty) ...[
            Text('Cases', style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary)),
            const SizedBox(height: AppDimensions.space2),
            ...client.cases.map((c) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.space2),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _getCaseTypeColor(c.type),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space2),
                  Text('Case #${c.caseNumber}', style: AppTextStyles.bodySmall),
                  const SizedBox(width: AppDimensions.space2),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: c.status.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                    ),
                    child: Text(
                      c.status.displayName,
                      style: AppTextStyles.labelSmall.copyWith(color: c.status.color, fontSize: 10),
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],

          const SizedBox(height: AppDimensions.space3),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppButton.outline(
                text: 'Message',
                isFullWidth: false,
                size: ButtonSize.small,
                onPressed: () => context.push('/chat/${client.id}'),
                leadingIcon: const Icon(Icons.chat_bubble_outline, size: 16),
              ),
              const SizedBox(width: AppDimensions.space2),
              AppButton.outline(
                text: 'Call',
                isFullWidth: false,
                size: ButtonSize.small,
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                leadingIcon: const Icon(Icons.phone_outlined, size: 16),
              ),
              const SizedBox(width: AppDimensions.space2),
              AppButton.primary(
                text: 'Schedule',
                isFullWidth: false,
                size: ButtonSize.small,
                onPressed: () => context.push('/lawyer/appointments'),
                leadingIcon: const Icon(Icons.calendar_month, size: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showClientDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusXLarge)),
      ),
      builder: (context) => _ClientDetailSheet(client: client),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active': return AppColors.success;
      case 'Pending': return AppColors.warning;
      case 'Past': return AppColors.textTertiary;
      default: return AppColors.textTertiary;
    }
  }

  Color _getCaseTypeColor(CaseType type) {
    switch (type) {
      case CaseType.criminal: return AppColors.error;
      case CaseType.civil: return AppColors.primaryGreen;
      case CaseType.family: return AppColors.info;
      case CaseType.property: return AppColors.warning;
      case CaseType.tax: return AppColors.goldAccent;
      case CaseType.corporate: return AppColors.success;
      case CaseType.labour: return const Color(0xFF7C3AED);
      case CaseType.constitutional: return AppColors.textTertiary;
      case CaseType.cyberCrime: return const Color(0xFFEC4899);
      case CaseType.other: return AppColors.textTertiary;
    }
  }

  String _formatLastActivity(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays < 1) return 'Today';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return diff.inDays > 30 ? '${(diff.inDays / 30).floor()} months ago' : '${diff.inDays} days ago';
  }
}

class _ClientDetailSheet extends StatelessWidget {
  final _LawyerClient client;

  const _ClientDetailSheet({required this.client});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) => Container(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppDimensions.space4),
                decoration: BoxDecoration(
                  color: AppColors.textTertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.softMint,
                  child: Text(
                    client.name[0],
                    style: AppTextStyles.headlineSmall.copyWith(color: AppColors.primaryGreen),
                  ),
                ),
                const SizedBox(width: AppDimensions.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(client.name, style: AppTextStyles.headlineSmall),
                      Text(client.status, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space4),
            _DetailRow(icon: Icons.phone_outlined, label: 'Phone', value: client.phone),
            _DetailRow(icon: Icons.email_outlined, label: 'Email', value: client.email),
            _DetailRow(icon: Icons.folder_outlined, label: 'Total Cases', value: '${client.casesCount}'),
            _DetailRow(icon: Icons.access_time_outlined, label: 'Last Activity', value: _formatLastActivity(client.lastActivity)),
            const SizedBox(height: AppDimensions.space4),
            Text('Cases', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            ...client.cases.map((c) => _CaseDetailCard(case_: c)).toList(),
            const SizedBox(height: AppDimensions.space4),
            Row(
              children: [
                Expanded(
                  child: AppButton.outline(
                    text: 'Message',
                    onPressed: () => context.push('/chat/${client.id}'),
                    leadingIcon: const Icon(Icons.chat_bubble_outline),
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: AppButton.primary(
                    text: 'Schedule Appointment',
                    onPressed: () => context.push('/lawyer/appointments'),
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

  Widget _DetailRow({required IconData icon, required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.space3),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryGreen, size: AppDimensions.iconMedium),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary)),
                Text(value, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatLastActivity(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays < 1) return 'Today';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return diff.inDays > 30 ? '${(diff.inDays / 30).floor()} months ago' : '${diff.inDays} days ago';
  }
}

class _CaseDetailCard extends StatelessWidget {
  final _ClientCase case_;

  const _CaseDetailCard({required this.case_});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.space3),
      margin: const EdgeInsets.only(bottom: AppDimensions.space2),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: _getCaseTypeColor(case_.type),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Case #${case_.caseNumber}', style: AppTextStyles.bodyMedium),
                Text(case_.type.displayName, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: case_.status.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
            ),
            child: Text(
              case_.status.displayName,
              style: AppTextStyles.labelSmall.copyWith(color: case_.status.color),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active': return AppColors.success;
      case 'Pending': return AppColors.warning;
      case 'Past': return AppColors.textTertiary;
      default: return AppColors.textTertiary;
    }
  }

  Color _getCaseTypeColor(CaseType type) {
    switch (type) {
      case CaseType.criminal: return AppColors.error;
      case CaseType.civil: return AppColors.primaryGreen;
      case CaseType.family: return AppColors.info;
      case CaseType.property: return AppColors.warning;
      case CaseType.tax: return AppColors.goldAccent;
      case CaseType.corporate: return AppColors.success;
      case CaseType.labour: return const Color(0xFF7C3AED);
      case CaseType.constitutional: return AppColors.textTertiary;
      case CaseType.cyberCrime: return const Color(0xFFEC4899);
      case CaseType.other: return AppColors.textTertiary;
    }
  }
}