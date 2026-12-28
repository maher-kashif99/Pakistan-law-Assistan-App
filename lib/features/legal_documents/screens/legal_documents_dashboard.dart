import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/document.dart';
import '../../../providers/app_providers.dart';

class LegalDocumentsDashboard extends ConsumerStatefulWidget {
  const LegalDocumentsDashboard({super.key});

  @override
  ConsumerState<LegalDocumentsDashboard> createState() =>
      _LegalDocumentsDashboardState();
}

class _LegalDocumentsDashboardState
    extends ConsumerState<LegalDocumentsDashboard>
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
    final documentsAsync = ref.watch(userDocumentsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Legal Documents', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'My Documents'),
            Tab(text: 'Templates'),
          ],
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textTertiary,
        ),
        actions: [
          IconButton(
            onPressed: () => context.push('/documents/type-selection'),
            icon: const Icon(Icons.add),
            tooltip: 'Create Document',
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildMyDocumentsTab(documentsAsync), _buildTemplatesTab()],
      ),
    );
  }

  Widget _buildMyDocumentsTab(AsyncValue<List<LegalDocument>> documentsAsync) {
    return documentsAsync.when(
      data: (documents) {
        if (documents.isEmpty) {
          return _buildEmptyState();
        }
        return ListView.builder(
          padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
          itemCount: documents.length,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(
              bottom: index == documents.length - 1 ? 0 : AppDimensions.space3,
            ),
            child: _DocumentListCard(document: documents[index]),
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
            Text('Failed to load documents', style: AppTextStyles.titleMedium),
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
              onPressed: () => ref.refresh(userDocumentsProvider),
            ),
          ],
        ),
      ),
    );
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
                Icons.description_outlined,
                size: 64,
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(height: AppDimensions.space4),
            Text('No Documents Yet', style: AppTextStyles.headlineMedium),
            const SizedBox(height: AppDimensions.space2),
            Text(
              'Create your first legal document using our AI-powered templates',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space4),
            AppButton.primary(
              text: 'Create Document',
              isFullWidth: false,
              onPressed: () => context.push('/documents/type-selection'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplatesTab() {
    final templates = DocumentTemplateType.values
        .where((t) => t != DocumentTemplateType.other)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
            cursorColor: AppColors.primaryGreen,
                        decoration: InputDecoration(
              hintText: 'Search templates...',
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textHint,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: AppColors.textTertiary,
              ),
              filled: true,
              fillColor: AppColors.cardBackground,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.space4,
                vertical: AppDimensions.space3,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                borderSide: const BorderSide(color: AppColors.borderLight),
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.space5),

          _buildCategorySection('Court Documents', [
            DocumentTemplateType.affidavit,
            DocumentTemplateType.powerOfAttorney,
            DocumentTemplateType.legalNotice,
          ]),
          _buildCategorySection('Property Documents', [
            DocumentTemplateType.rentAgreement,
            DocumentTemplateType.saleDeed,
            DocumentTemplateType.giftDeed,
          ]),
          _buildCategorySection('Business Documents', [
            DocumentTemplateType.contractAgreement,
            DocumentTemplateType.partnershipDeed,
            DocumentTemplateType.nda,
            DocumentTemplateType.employmentContract,
            DocumentTemplateType.loanAgreement,
            DocumentTemplateType.promissoryNote,
          ]),
          _buildCategorySection('Personal Documents', [
            DocumentTemplateType.willTestament,
          ]),
        ],
      ),
    );
  }

  Widget _buildCategorySection(
    String title,
    List<DocumentTemplateType> templates,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.titleMedium),
        const SizedBox(height: AppDimensions.space3),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppDimensions.space3,
            mainAxisSpacing: AppDimensions.space3,
            childAspectRatio: 0.9,
          ),
          itemCount: templates.length,
          itemBuilder: (context, index) => _TemplateCard(
            type: templates[index],
            onTap: () =>
                context.push('/documents/generator/${templates[index].name}'),
          ),
        ),
        const SizedBox(height: AppDimensions.space5),
      ],
    );
  }
}

class _DocumentListCard extends StatelessWidget {
  final LegalDocument document;

  const _DocumentListCard({required this.document});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/documents/preview/${document.id}'),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space3),
            decoration: BoxDecoration(
              color: _getStatusColor(document.status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              _getTypeIcon(document.type),
              color: _getStatusColor(document.status),
              size: 24,
            ),
          ),
          const SizedBox(width: AppDimensions.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        document.title,
                        style: AppTextStyles.titleMedium,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(
                          document.status,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusRound,
                        ),
                      ),
                      child: Text(
                        document.status.displayName,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: _getStatusColor(document.status),
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  document.type.displayName,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: AppDimensions.space2),
                Text(
                  'Updated ${DateFormat('MMM d, yyyy').format(document.updatedAt ?? document.createdAt ?? DateTime.now())}',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) => _handleAction(context, value),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'preview',
                child: Row(
                  children: [
                    Icon(Icons.visibility, size: 18),
                    SizedBox(width: 8),
                    Text('Preview'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, size: 18),
                    SizedBox(width: 8),
                    Text('Edit'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'download',
                child: Row(
                  children: [
                    Icon(Icons.download, size: 18),
                    SizedBox(width: 8),
                    Text('Download'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    Icon(Icons.share, size: 18),
                    SizedBox(width: 8),
                    Text('Share'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'send_review',
                child: Row(
                  children: [
                    Icon(Icons.send, size: 18),
                    SizedBox(width: 8),
                    Text('Send for Review'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, size: 18, color: AppColors.error),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: AppColors.error)),
                  ],
                ),
              ),
            ],
            icon: const Icon(Icons.more_vert, color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }

  void _handleAction(BuildContext context, String action) {
    switch (action) {
      case 'preview':
        context.push('/documents/preview/${document.id}');
        break;
      case 'edit':
        context.push('/documents/generator/${document.type.name}');
        break;
      case 'download':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Downloading ${document.title}')),
        );
        break;
      case 'share':
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Sharing ${document.title}')));
        break;
      case 'send_review':
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Sent for lawyer review')));
        break;
      case 'delete':
        break;
    }
  }

  Color _getStatusColor(DocumentStatus status) {
    return status.color;
  }

  IconData _getTypeIcon(DocumentTemplateType type) {
    return _TemplateCard._getTypeIcon(type);
  }
}

class _TemplateCard extends StatelessWidget {
  final DocumentTemplateType type;
  final VoidCallback onTap;

  const _TemplateCard({required this.type, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space3),
            decoration: BoxDecoration(
              color: _getCategoryColor(type.category).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              _getTypeIcon(type),
              color: _getCategoryColor(type.category),
              size: 28,
            ),
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(
            type.displayName,
            style: AppTextStyles.labelMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppDimensions.space1),
          Text(
            type.description,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textTertiary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getCategoryColor(
                    type.category,
                  ).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusRound,
                  ),
                ),
                child: Text(
                  type.category,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: _getCategoryColor(type.category),
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                Icons.chevron_right,
                color: AppColors.textTertiary,
                size: AppDimensions.iconMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  static IconData _getTypeIcon(DocumentTemplateType type) {
    switch (type) {
      case DocumentTemplateType.affidavit:
        return Icons.article;
      case DocumentTemplateType.powerOfAttorney:
        return Icons.assignment_ind;
      case DocumentTemplateType.legalNotice:
        return Icons.mail;
      case DocumentTemplateType.contractAgreement:
        return Icons.description;
      case DocumentTemplateType.willTestament:
        return Icons.menu_book;
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed:
        return Icons.home;
      case DocumentTemplateType.partnershipDeed:
        return Icons.handshake;
      case DocumentTemplateType.nda:
        return Icons.security;
      case DocumentTemplateType.employmentContract:
        return Icons.work;
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote:
        return Icons.attach_money;
      case DocumentTemplateType.other:
        return Icons.insert_drive_file;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Court':
        return AppColors.info;
      case 'Property':
        return AppColors.warning;
      case 'Business':
        return AppColors.primaryGreen;
      case 'Personal':
        return AppColors.goldAccent;
      default:
        return AppColors.textTertiary;
    }
  }
}
