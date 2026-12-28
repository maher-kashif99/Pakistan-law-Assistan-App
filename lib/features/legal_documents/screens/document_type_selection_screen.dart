import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/document.dart';

class DocumentTypeSelectionScreen extends StatelessWidget {
  const DocumentTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final templates = DocumentTemplateType.values.where((t) => t != DocumentTemplateType.other).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Select Document Type', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              cursorColor: AppColors.primaryGreen,
                            decoration: InputDecoration(
                hintText: 'Search document types...',
                hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                filled: true,
                fillColor: AppColors.cardBackground,
                contentPadding: const EdgeInsets.symmetric(horizontal: AppDimensions.space4, vertical: AppDimensions.space3),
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
      ),
    );
  }

  Widget _buildCategorySection(String title, List<DocumentTemplateType> templates) {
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
            onTap: () => context.push('/documents/generator/${templates[index].name}'),
          ),
        ),
        const SizedBox(height: AppDimensions.space5),
      ],
    );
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
            child: Icon(_getTypeIcon(type), color: _getCategoryColor(type.category), size: 28),
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(type.displayName, style: AppTextStyles.labelMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: AppDimensions.space1),
          Text(type.description, style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary), maxLines: 2, overflow: TextOverflow.ellipsis),
          const Spacer(),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getCategoryColor(type.category).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                ),
                child: Text(type.category, style: AppTextStyles.labelSmall.copyWith(color: _getCategoryColor(type.category))),
              ),
              const Spacer(),
              Icon(Icons.chevron_right, color: AppColors.textTertiary, size: AppDimensions.iconMedium),
            ],
          ),
        ],
      ),
    );
  }

  static IconData _getTypeIcon(DocumentTemplateType type) {
    switch (type) {
      case DocumentTemplateType.affidavit: return Icons.article;
      case DocumentTemplateType.powerOfAttorney: return Icons.assignment_ind;
      case DocumentTemplateType.legalNotice: return Icons.mail;
      case DocumentTemplateType.contractAgreement: return Icons.description;
      case DocumentTemplateType.willTestament: return Icons.menu_book;
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed: return Icons.home;
      case DocumentTemplateType.partnershipDeed: return Icons.handshake;
      case DocumentTemplateType.nda: return Icons.security;
      case DocumentTemplateType.employmentContract: return Icons.work;
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote: return Icons.attach_money;
      case DocumentTemplateType.other: return Icons.insert_drive_file;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Court': return AppColors.info;
      case 'Property': return AppColors.warning;
      case 'Business': return AppColors.primaryGreen;
      case 'Personal': return AppColors.goldAccent;
      default: return AppColors.textTertiary;
    }
  }
}