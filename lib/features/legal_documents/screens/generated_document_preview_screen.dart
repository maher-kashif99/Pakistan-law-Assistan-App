import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/document.dart';

class GeneratedDocumentPreviewScreen extends StatelessWidget {
  final String documentId;
  final DocumentTemplateType? documentType;
  final Map<String, dynamic>? formData;
  final String? language;
  final String? tone;

  const GeneratedDocumentPreviewScreen({
    super.key,
    required this.documentId,
    this.documentType,
    this.formData,
    this.language,
    this.tone,
  });

  @override
  Widget build(BuildContext context) {
    final docType = documentType ?? DocumentTemplateType.affidavit;
    final data = formData ?? {};
    final lang = language ?? 'English';
    final docTone = tone ?? 'Formal';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Document Preview', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _downloadDocument(context),
            icon: const Icon(Icons.download),
            tooltip: 'Download PDF',
          ),
          IconButton(
            onPressed: () => _shareDocument(context),
            icon: const Icon(Icons.share),
            tooltip: 'Share',
          ),
          IconButton(
            onPressed: () => _printDocument(context),
            icon: const Icon(Icons.print),
            tooltip: 'Print',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              border: Border(bottom: BorderSide(color: AppColors.divider)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.space2),
                      decoration: BoxDecoration(
                        color: _getTypeColor(docType).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      ),
                      child: Icon(_getTypeIcon(docType), color: _getTypeColor(docType), size: 24),
                    ),
                    const SizedBox(width: AppDimensions.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_generateTitle(docType, data), style: AppTextStyles.titleMedium),
                          Text('Generated on ${DateFormat('MMM d, yyyy').format(DateTime.now())} • $lang • $docTone', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
              child: AppCard(
                padding: const EdgeInsets.all(AppDimensions.space6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildDocumentContent(docType, data),
                ),
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            decoration: BoxDecoration(
              color: AppColors.warningLight,
              border: Border(top: BorderSide(color: AppColors.warning.withValues(alpha: 0.3))),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline, color: AppColors.warning, size: 20),
                const SizedBox(width: AppDimensions.space2),
                Expanded(
                  child: Text(
                    'This document is generated for informational purposes. Please review carefully and consult a lawyer before use.',
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.warning),
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              border: Border(top: BorderSide(color: AppColors.divider)),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: AppButton.outline(
                      text: 'Edit',
                      onPressed: () => context.pop(),
                      leadingIcon: const Icon(Icons.edit),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space3),
                  Expanded(
                    child: AppButton.primary(
                      text: 'Save & Finalize',
                      onPressed: () => _saveDocument(context),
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

  List<Widget> _buildDocumentContent(DocumentTemplateType type, Map<String, dynamic> data) {
    switch (type) {
      case DocumentTemplateType.affidavit:
        return _buildAffidavitContent(data);
      case DocumentTemplateType.powerOfAttorney:
        return _buildPowerOfAttorneyContent(data);
      case DocumentTemplateType.legalNotice:
        return _buildLegalNoticeContent(data);
      case DocumentTemplateType.rentAgreement:
        return _buildRentAgreementContent(data);
      case DocumentTemplateType.willTestament:
        return _buildWillContent(data);
      default:
        return _buildGenericContent(data);
    }
  }

  List<Widget> _buildAffidavitContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'AFFIDAVIT',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('I, ${data['deponent_name'] ?? '[Deponent Name]'}, son/daughter of [Father\'s Name], bearing CNIC No. ${data['deponent_cnic'] ?? '[CNIC]'}, resident of ${data['deponent_address'] ?? '[Address]'}, do hereby solemnly affirm and declare as under:'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('1. That I am a citizen of Pakistan and competent to make this affidavit.'),
      _Paragraph('2. That the purpose of this affidavit is ${data['affidavit_purpose'] ?? '[State Purpose]'}.'),
      _Paragraph('3. That the following facts are true and correct to the best of my knowledge and belief:'),
      const SizedBox(height: AppDimensions.space2),
      _Paragraph(data['facts'] ?? '[State the facts you are declaring under oath]'),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('VERIFICATION:'),
      _Paragraph('Verified on this ${DateFormat('d').format(DateTime.now())} day of ${DateFormat('MMMM').format(DateTime.now())}, ${DateFormat('yyyy').format(DateTime.now())} at [City] that the contents of the above affidavit are true and correct to the best of my knowledge and belief and nothing material has been concealed therefrom.'),
      const SizedBox(height: AppDimensions.space6),
      _SignatureBlock('Deponent'),
    ];
  }

  List<Widget> _buildPowerOfAttorneyContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'POWER OF ATTORNEY',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('KNOW ALL MEN BY THESE PRESENTS THAT I, ${data['principal_name'] ?? '[Principal Name]'}, CNIC No. ${data['principal_cnic'] ?? '[CNIC]'}, resident of ${data['principal_address'] ?? '[Address]'} (hereinafter referred to as "the Principal"), DO HEREBY APPOINT, NOMINATE AND CONSTITUTE ${data['attorney_name'] ?? '[Attorney Name]'}, CNIC No. ${data['attorney_cnic'] ?? '[CNIC]'}, resident of ${data['attorney_address'] ?? '[Address]'} (hereinafter referred to as "the Attorney"), as my true and lawful attorney.'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('TO DO, EXECUTE AND PERFORM the following acts, deeds and things on my behalf and in my name:'),
      const SizedBox(height: AppDimensions.space2),
      _Paragraph(data['powers'] ?? '[List specific powers granted]'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('This Power of Attorney shall remain in force ${data['duration'] ?? '[until revoked/specific period]'} unless revoked earlier by me in writing.'),
      const SizedBox(height: AppDimensions.space6),
      _SignatureBlock('Principal'),
      const SizedBox(height: AppDimensions.space4),
      _SignatureBlock('Attorney (Acceptance)'),
      const SizedBox(height: AppDimensions.space4),
      _SignatureBlock('Witness 1'),
      _SignatureBlock('Witness 2'),
    ];
  }

  List<Widget> _buildLegalNoticeContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'LEGAL NOTICE',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('TO: ${data['recipient_name'] ?? '[Recipient Name]'}'),
      _Paragraph('${data['recipient_address'] ?? '[Recipient Address]'}'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('FROM: ${data['sender_name'] ?? '[Sender Name]'}'),
      _Paragraph('${data['sender_address'] ?? '[Sender Address]'}'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('SUBJECT: ${data['subject'] ?? '[Subject]'}'),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('Dear Sir/Madam,'),
      const SizedBox(height: AppDimensions.space2),
      _Paragraph(data['facts'] ?? '[Background facts leading to this notice]'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('THROUGH THIS NOTICE, I HEREBY DEMAND THAT YOU:'),
      const SizedBox(height: AppDimensions.space2),
      _Paragraph(data['demand'] ?? '[Specific demand]'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('YOU ARE HEREBY REQUIRED TO COMPLY WITH THE ABOVE DEMAND WITHIN ${data['deadline_days'] ?? '[15]'} DAYS FROM THE RECEIPT OF THIS NOTICE, FAILING WHICH I SHALL BE CONSTRAINED TO INITIATE APPROPRIATE LEGAL PROCEEDINGS AGAINST YOU AT YOUR RISK AND COST.'),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('A COPY OF THIS NOTICE HAS BEEN RETAINED FOR RECORD.'),
      const SizedBox(height: AppDimensions.space6),
      _SignatureBlock('Sender'),
    ];
  }

  List<Widget> _buildRentAgreementContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'RENT AGREEMENT',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('This Rent Agreement is made on ${DateFormat('d MMMM, yyyy').format(DateTime.now())} BETWEEN:'),
      const SizedBox(height: AppDimensions.space2),
      _Paragraph('${data['landlord_name'] ?? '[Landlord Name]'}, CNIC ${data['landlord_cnic'] ?? '[CNIC]'} (hereinafter "Landlord")'),
      _Paragraph('AND'),
      _Paragraph('${data['tenant_name'] ?? '[Tenant Name]'}, CNIC ${data['tenant_cnic'] ?? '[CNIC]'} (hereinafter "Tenant")'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('FOR THE PROPERTY: ${data['property_address'] ?? '[Property Address]'}'),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('TERMS AND CONDITIONS:'),
      _Paragraph('1. Monthly Rent: PKR ${data['monthly_rent'] ?? '[Amount]'}'),
      _Paragraph('2. Security Deposit: PKR ${data['security_deposit'] ?? '[Amount]'} (refundable)'),
      _Paragraph('3. Duration: ${data['duration_months'] ?? '[Months]'} months starting from ${data['start_date'] ?? '[Date]'}'),
      _Paragraph('4. Rent due by 5th of each month'),
      _Paragraph('5. Utility bills to be paid by Tenant'),
      _Paragraph('6. No subletting without written consent'),
      if ((data['special_terms'] ?? '').isNotEmpty) ...[
        const SizedBox(height: AppDimensions.space2),
        _Paragraph('Special Terms: ${data['special_terms']}'),
      ],
      const SizedBox(height: AppDimensions.space6),
      _SignatureBlock('Landlord'),
      _SignatureBlock('Tenant'),
      _SignatureBlock('Witness 1'),
      _SignatureBlock('Witness 2'),
    ];
  }

  List<Widget> _buildWillContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'LAST WILL AND TESTAMENT',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      _Paragraph('I, ${data['testator_name'] ?? '[Testator Name]'}, CNIC ${data['testator_cnic'] ?? '[CNIC]'}, resident of ${data['testator_address'] ?? '[Address]'}, being of sound mind and memory, do hereby make, publish and declare this to be my Last Will and Testament, revoking all previous wills and codicils.'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('APPOINTMENT OF EXECUTOR:'),
      _Paragraph('I appoint ${data['executor_name'] ?? '[Executor Name]'}, CNIC ${data['executor_cnic'] ?? '[CNIC]'} as the Executor of this Will.'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('DISTRIBUTION OF ASSETS:'),
      _Paragraph(data['beneficiaries'] ?? '[List beneficiaries with shares]'),
      const SizedBox(height: AppDimensions.space3),
      _Paragraph('ASSETS INCLUDE:'),
      _Paragraph(data['assets'] ?? '[List assets]'),
      if ((data['special_instructions'] ?? '').isNotEmpty) ...[
        const SizedBox(height: AppDimensions.space3),
        _Paragraph('SPECIAL INSTRUCTIONS:'),
        _Paragraph(data['special_instructions']!),
      ],
      const SizedBox(height: AppDimensions.space6),
      _SignatureBlock('Testator'),
      const SizedBox(height: AppDimensions.space4),
      _SignatureBlock('Witness 1'),
      _SignatureBlock('Witness 2'),
    ];
  }

  List<Widget> _buildGenericContent(Map<String, dynamic> data) {
    return [
      Center(
        child: Text(
          'LEGAL DOCUMENT',
          style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
      ),
      const SizedBox(height: AppDimensions.space4),
      ...data.entries.map((e) => _Paragraph('${e.key}: ${e.value}')).toList(),
    ];
  }

  String _generateTitle(DocumentTemplateType type, Map<String, dynamic> data) {
    switch (type) {
      case DocumentTemplateType.affidavit:
        return 'Affidavit of ${data['deponent_name'] ?? 'Deponent'}';
      case DocumentTemplateType.powerOfAttorney:
        return 'Power of Attorney - ${data['principal_name'] ?? 'Principal'} to ${data['attorney_name'] ?? 'Attorney'}';
      case DocumentTemplateType.legalNotice:
        return 'Legal Notice to ${data['recipient_name'] ?? 'Recipient'}';
      case DocumentTemplateType.rentAgreement:
        return 'Rent Agreement - ${data['landlord_name'] ?? 'Landlord'} & ${data['tenant_name'] ?? 'Tenant'}';
      case DocumentTemplateType.willTestament:
        return 'Will of ${data['testator_name'] ?? 'Testator'}';
      default:
        return type.displayName;
    }
  }

  void _downloadDocument(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Downloading PDF...')),
    );
  }

  void _shareDocument(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sharing document...')),
    );
  }

  void _printDocument(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Printing document...')),
    );
  }

  void _saveDocument(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Document saved successfully!')),
    );
    context.go('/documents');
  }

  Color _getTypeColor(DocumentTemplateType type) {
    switch (type) {
      case DocumentTemplateType.affidavit: return AppColors.goldAccent;
      case DocumentTemplateType.powerOfAttorney: return AppColors.primaryGreen;
      case DocumentTemplateType.legalNotice: return AppColors.warning;
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed: return AppColors.info;
      case DocumentTemplateType.willTestament: return const Color(0xFF7C3AED);
      case DocumentTemplateType.contractAgreement:
      case DocumentTemplateType.partnershipDeed:
      case DocumentTemplateType.nda:
      case DocumentTemplateType.employmentContract:
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote: return AppColors.success;
      default: return AppColors.textTertiary;
    }
  }

  IconData _getTypeIcon(DocumentTemplateType type) {
    switch (type) {
      case DocumentTemplateType.affidavit: return Icons.article;
      case DocumentTemplateType.powerOfAttorney: return Icons.assignment_ind;
      case DocumentTemplateType.legalNotice: return Icons.mail;
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed: return Icons.home;
      case DocumentTemplateType.willTestament: return Icons.menu_book;
      case DocumentTemplateType.contractAgreement:
      case DocumentTemplateType.partnershipDeed: return Icons.description;
      case DocumentTemplateType.nda: return Icons.security;
      case DocumentTemplateType.employmentContract: return Icons.work;
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote: return Icons.attach_money;
      default: return Icons.insert_drive_file;
    }
  }
}

class _Paragraph extends StatelessWidget {
  final String text;

  const _Paragraph(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: Text(
        text,
        style: AppTextStyles.bodyMedium.copyWith(height: 1.7),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class _SignatureBlock extends StatelessWidget {
  final String label;

  const _SignatureBlock(this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppDimensions.space2),
        Container(
          width: 200,
          height: 1.5,
          color: AppColors.textTertiary,
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary)),
        const SizedBox(height: AppDimensions.space3),
      ],
    );
  }
}
