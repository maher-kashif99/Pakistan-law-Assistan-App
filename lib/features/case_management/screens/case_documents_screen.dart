import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/case.dart';

class CaseDocumentsScreen extends StatefulWidget {
  final String caseId;

  const CaseDocumentsScreen({super.key, required this.caseId});

  @override
  State<CaseDocumentsScreen> createState() => _CaseDocumentsScreenState();
}

class _CaseDocumentsScreenState extends State<CaseDocumentsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Evidence', 'Court Orders', 'Notices', 'Agreements', 'Pending'];

  final List<_CaseDocument> _documents = [
    _CaseDocument(
      id: '1',
      name: 'Property_Registry.pdf',
      type: DocumentType.agreement,
      size: 2457600,
      uploadedBy: 'You',
      uploadedAt: DateTime.now().subtract(const Duration(days: 5)),
      tags: ['Evidence', 'Property'],
    ),
    _CaseDocument(
      id: '2',
      name: 'Court_Order_Adjournment.pdf',
      type: DocumentType.courtOrder,
      size: 512000,
      uploadedBy: 'Barrister Ahmed Hassan',
      uploadedAt: DateTime.now().subtract(const Duration(days: 10)),
      tags: ['Court Order'],
    ),
    _CaseDocument(
      id: '3',
      name: 'Legal_Notice_Reply.pdf',
      type: DocumentType.notice,
      size: 1024000,
      uploadedBy: 'You',
      uploadedAt: DateTime.now().subtract(const Duration(days: 15)),
      tags: ['Notice', 'Reply'],
    ),
    _CaseDocument(
      id: '4',
      name: 'Sale_Deed_Copy.pdf',
      type: DocumentType.agreement,
      size: 3145728,
      uploadedBy: 'Opposing Party',
      uploadedAt: DateTime.now().subtract(const Duration(days: 20)),
      tags: ['Evidence', 'Property'],
    ),
    _CaseDocument(
      id: '5',
      name: 'Affidavit_Ownership.pdf',
      type: DocumentType.affidavit,
      size: 768000,
      uploadedBy: 'You',
      uploadedAt: DateTime.now().subtract(const Duration(days: 25)),
      tags: ['Evidence'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredDocs = _selectedFilter == 'All'
        ? _documents
        : _documents.where((d) => d.tags.contains(_selectedFilter) || _getDocCategory(d.type) == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Case Documents', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _showUploadOptions,
            icon: const Icon(Icons.cloud_upload_outlined),
            tooltip: 'Upload Document',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingHorizontal),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: EdgeInsets.only(right: index == _filters.length - 1 ? 0 : AppDimensions.space2),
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
              },
            ),
          ),
          const SizedBox(height: AppDimensions.space3),

          Expanded(
            child: filteredDocs.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
                    itemCount: filteredDocs.length,
                    itemBuilder: (context, index) => Padding(
                      padding: EdgeInsets.only(bottom: index == filteredDocs.length - 1 ? 0 : AppDimensions.space3),
                      child: _DocumentCard(document: filteredDocs[index]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showUploadOptions,
        icon: const Icon(Icons.cloud_upload),
        label: const Text('Upload'),
        backgroundColor: AppColors.primaryGreen,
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
              child: Icon(Icons.folder_open, size: 64, color: AppColors.primaryGreen),
            ),
            const SizedBox(height: AppDimensions.space4),
            Text('No Documents Found', style: AppTextStyles.headlineMedium),
            const SizedBox(height: AppDimensions.space2),
            Text(
              _selectedFilter == 'All' 
                  ? 'Upload your first document to get started'
                  : 'No documents in this category',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space4),
            AppButton.primary(
              text: 'Upload Document',
              isFullWidth: false,
              onPressed: _showUploadOptions,
            ),
          ],
        ),
      ),
    );
  }

  void _showUploadOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusXLarge)),
      ),
      builder: (context) => _UploadOptionsSheet(
        onUpload: (type, fileName) {
          setState(() {
            _documents.add(_CaseDocument(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              name: fileName,
              type: type,
              size: 1024000,
              uploadedBy: 'You',
              uploadedAt: DateTime.now(),
              tags: [_getDocCategory(type)],
            ));
          });
        },
      ),
    );
  }

  String _getDocCategory(DocumentType type) {
    switch (type) {
      case DocumentType.evidence:
      case DocumentType.affidavit:
        return 'Evidence';
      case DocumentType.courtOrder:
        return 'Court Orders';
      case DocumentType.notice:
      case DocumentType.legalNotice:
        return 'Notices';
      case DocumentType.agreement:
      case DocumentType.contract:
      case DocumentType.powerOfAttorney:
        return 'Agreements';
      default:
        return 'Other';
    }
  }
}

class _CaseDocument {
  final String id;
  final String name;
  final DocumentType type;
  final int size;
  final String uploadedBy;
  final DateTime uploadedAt;
  final List<String> tags;

  _CaseDocument({
    required this.id,
    required this.name,
    required this.type,
    required this.size,
    required this.uploadedBy,
    required this.uploadedAt,
    required this.tags,
  });
}

class _DocumentCard extends StatelessWidget {
  final _CaseDocument document;

  const _DocumentCard({required this.document});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => _previewDocument(context),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space3),
            decoration: BoxDecoration(
              color: _getTypeColor(document.type).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(_getTypeIcon(document.type), color: _getTypeColor(document.type), size: 24),
          ),
          const SizedBox(width: AppDimensions.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(document.name, style: AppTextStyles.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: AppDimensions.space1),
                Row(
                  children: [
                    Text(_formatSize(document.size), style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                    const SizedBox(width: AppDimensions.space3),
                    Text('•', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                    const SizedBox(width: AppDimensions.space3),
                    Text('by ${document.uploadedBy}', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                    const SizedBox(width: AppDimensions.space3),
                    Text('•', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                    const SizedBox(width: AppDimensions.space3),
                    Text(DateFormat('MMM d, yyyy').format(document.uploadedAt), style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                  ],
                ),
                if (document.tags.isNotEmpty) ...[
                  const SizedBox(height: AppDimensions.space2),
                  Wrap(
                    spacing: 4,
                    children: document.tags.map((tag) => Chip(
                      label: Text(tag, style: AppTextStyles.caption.copyWith(fontSize: 10)),
                      backgroundColor: AppColors.softMint,
                      side: BorderSide.none,
                      labelStyle: AppTextStyles.caption.copyWith(color: AppColors.primaryGreen, fontSize: 10),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    )).toList(),
                  ),
                ],
              ],
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) => _handleAction(context, value),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'preview', child: Row(children: [Icon(Icons.visibility, size: 18), SizedBox(width: 8), Text('Preview')])),
              const PopupMenuItem(value: 'download', child: Row(children: [Icon(Icons.download, size: 18), SizedBox(width: 8), Text('Download')])),
              const PopupMenuItem(value: 'share', child: Row(children: [Icon(Icons.share, size: 18), SizedBox(width: 8), Text('Share')])),
              const PopupMenuItem(value: 'ai_analysis', child: Row(children: [Icon(Icons.psychology, size: 18), SizedBox(width: 8), Text('AI Analysis')])),
              const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete, size: 18, color: AppColors.error), SizedBox(width: 8), Text('Delete', style: TextStyle(color: AppColors.error))])),
            ],
            icon: const Icon(Icons.more_vert, color: AppColors.textTertiary),
          ),
        ],
      ),
    );
  }

  void _previewDocument(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Previewing ${document.name}')),
    );
  }

  void _handleAction(BuildContext context, String action) {
    switch (action) {
      case 'preview':
        _previewDocument(context);
        break;
      case 'download':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Downloading ${document.name}')),
        );
        break;
      case 'share':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Sharing ${document.name}')),
        );
        break;
      case 'ai_analysis':
        context.push('/documents/analysis');
        break;
      case 'delete':
        _showDeleteDialog(context);
        break;
    }
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Document', style: AppTextStyles.headlineSmall),
        content: Text('Are you sure you want to delete ${document.name}?', style: AppTextStyles.bodyMedium),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppTextStyles.link)),
          AppButton.primary(
            text: 'Delete',
            isFullWidth: false,
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${document.name} deleted')),
              );
            },
          ),
        ],
      ),
    );
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  Color _getTypeColor(DocumentType type) {
    switch (type) {
      case DocumentType.evidence: return AppColors.info;
      case DocumentType.courtOrder: return AppColors.success;
      case DocumentType.notice:
      case DocumentType.legalNotice: return AppColors.warning;
      case DocumentType.agreement:
      case DocumentType.contract:
      case DocumentType.powerOfAttorney: return AppColors.primaryGreen;
      case DocumentType.affidavit: return AppColors.goldAccent;
      case DocumentType.will: return const Color(0xFF7C3AED);
      default: return AppColors.textTertiary;
    }
  }

  IconData _getTypeIcon(DocumentType type) {
    switch (type) {
      case DocumentType.evidence: return Icons.photo_library;
      case DocumentType.courtOrder: return Icons.description;
      case DocumentType.notice:
      case DocumentType.legalNotice: return Icons.mail;
      case DocumentType.agreement:
      case DocumentType.contract:
      case DocumentType.powerOfAttorney: return Icons.handshake;
      case DocumentType.affidavit: return Icons.article;
      case DocumentType.will: return Icons.menu_book;
      default: return Icons.insert_drive_file;
    }
  }
}

class _UploadOptionsSheet extends StatelessWidget {
  final Function(DocumentType, String) onUpload;

  const _UploadOptionsSheet({required this.onUpload});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: AppDimensions.space4),
            decoration: BoxDecoration(
              color: AppColors.textTertiary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Text('Upload Document', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space4),
          _UploadOption(
            icon: Icons.photo_library,
            title: 'Choose from Gallery',
            subtitle: 'Select PDF, images, or documents',
            onTap: () {
              context.pop();
              onUpload(DocumentType.other, 'Document.pdf');
            },
          ),
          _UploadOption(
            icon: Icons.camera_alt,
            title: 'Scan with Camera',
            subtitle: 'Scan physical documents',
            onTap: () {
              context.pop();
              onUpload(DocumentType.other, 'Scanned_Document.pdf');
            },
          ),
          _UploadOption(
            icon: Icons.description,
            title: 'Create New Document',
            subtitle: 'Generate using AI templates',
            onTap: () {
              context.pop();
              context.push('/documents/type-selection');
            },
          ),
          const SizedBox(height: AppDimensions.space4),
        ],
      ),
    );
  }
}

class _UploadOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _UploadOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.space4),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: AppColors.softMint,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Icon(icon, color: AppColors.primaryGreen, size: 24),
            ),
            const SizedBox(width: AppDimensions.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.bodyMedium),
                  Text(subtitle, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}