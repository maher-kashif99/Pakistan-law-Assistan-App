import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/document.dart';

class DocumentAnalysisScreen extends StatefulWidget {
  const DocumentAnalysisScreen({super.key});

  @override
  State<DocumentAnalysisScreen> createState() => _DocumentAnalysisScreenState();
}

class _DocumentAnalysisScreenState extends State<DocumentAnalysisScreen> {
  String? _selectedFilePath;
  String? _selectedFileName;
  bool _isAnalyzing = false;
  _DocumentAnalysisResult? _analysisResult;
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Document Scanner & Analysis', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUploadArea(),
            const SizedBox(height: AppDimensions.space5),
            if (_selectedFilePath != null &&
                (_selectedFileName!.toLowerCase().endsWith('.jpg') ||
                    _selectedFileName!.toLowerCase().endsWith('.jpeg') ||
                    _selectedFileName!.toLowerCase().endsWith('.png'))) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                child: Image.file(File(_selectedFilePath!),
                    height: 260, width: double.infinity, fit: BoxFit.cover),
              ),
              const SizedBox(height: AppDimensions.space5),
            ],
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Document Text', style: AppTextStyles.titleMedium),
                  const SizedBox(height: AppDimensions.space2),
                  Text(
                    'Paste or type the text of the document. TXT files are read automatically. Analysis runs on this text on your device.',
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textTertiary),
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                    cursorColor: AppColors.primaryGreen,
                                        controller: _textController,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      hintText: 'Paste document text here...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  AppButton.primary(
                    text: _isAnalyzing ? 'Analyzing...' : 'Analyze Text',
                    isLoading: _isAnalyzing,
                    onPressed: _isAnalyzing ? null : _analyzeDocument,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            if (_analysisResult != null) ...[
              _buildAnalysisResults(),
            ],

            if (_analysisResult != null) ...[
              const SizedBox(height: AppDimensions.space5),
              _buildAskQuestion(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildUploadArea() {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.space6),
      child: _selectedFilePath == null
          ? Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDimensions.space5),
                  decoration: BoxDecoration(
                    color: AppColors.softMint,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.cloud_upload_outlined, color: AppColors.primaryGreen, size: 48),
                ),
                const SizedBox(height: AppDimensions.space4),
                Text('Scan or Upload a Document', style: AppTextStyles.titleMedium),
                const SizedBox(height: AppDimensions.space2),
                Text(
                  'FIR, notice, agreement or court document. PDF, JPG, PNG or TXT. For best analysis, paste the document text below (OCR needs a connected backend).',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
                ),
                const SizedBox(height: AppDimensions.space4),
                Wrap(
                  spacing: AppDimensions.space3,
                  runSpacing: AppDimensions.space3,
                  alignment: WrapAlignment.center,
                  children: [
                    AppButton.primary(
                      text: 'Scan with Camera',
                      isFullWidth: false,
                      onPressed: () => _pickImage(ImageSource.camera),
                      leadingIcon: const Icon(Icons.photo_camera_outlined),
                    ),
                    AppButton.outline(
                      text: 'Gallery',
                      isFullWidth: false,
                      onPressed: () => _pickImage(ImageSource.gallery),
                      leadingIcon: const Icon(Icons.photo_library_outlined),
                    ),
                    AppButton.outline(
                      text: 'PDF / File',
                      isFullWidth: false,
                      onPressed: _pickFile,
                      leadingIcon: const Icon(Icons.folder_open),
                    ),
                  ],
                ),
              ],
            )
          : Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppDimensions.space3),
                      decoration: BoxDecoration(
                        color: _getFileTypeColor(_selectedFileName!).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      ),
                      child: Icon(_getFileTypeIcon(_selectedFileName!), color: _getFileTypeColor(_selectedFileName!), size: 24),
                    ),
                    const SizedBox(width: AppDimensions.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_selectedFileName!, style: AppTextStyles.bodyMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text('Ready for analysis', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _selectedFilePath = null),
                      icon: const Icon(Icons.close, color: AppColors.textTertiary),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space4),
                AppButton.primary(
                  text: _isAnalyzing ? 'Analyzing...' : 'Analyze Document',
                  isLoading: _isAnalyzing,
                  onPressed: _isAnalyzing ? null : _analyzeDocument,
                ),
              ],
            ),
    );
  }

  Widget _buildAnalysisResults() {
    final result = _analysisResult!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Analysis Results', style: AppTextStyles.headlineSmall),
        const SizedBox(height: AppDimensions.space4),

        AppCard(
          padding: const EdgeInsets.all(AppDimensions.space4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.summarize, color: AppColors.primaryGreen, size: 24),
                  const SizedBox(width: AppDimensions.space3),
                  Text('Document Summary', style: AppTextStyles.titleMedium),
                ],
              ),
              const SizedBox(height: AppDimensions.space3),
              Text(result.summary, style: AppTextStyles.bodyMedium),
              const SizedBox(height: AppDimensions.space3),
              Wrap(
                spacing: AppDimensions.space2,
                runSpacing: AppDimensions.space2,
                children: [
                  _InfoTag(label: 'Type', value: result.documentType),
                  _InfoTag(label: 'Parties', value: result.keyParties.join(', ')),
                  _InfoTag(label: 'Key Dates', value: result.keyDates.join(', ')),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppDimensions.space4),

        if (result.risks.isNotEmpty) ...[
          Text('Risk Flags', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space3),
          ...result.risks.map((risk) => Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.space3),
            child: _RiskCard(risk: risk),
          )).toList(),
          const SizedBox(height: AppDimensions.space4),
        ],

        if (result.missingClauses.isNotEmpty) ...[
          Text('Missing Clauses', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space3),
          AppCard(
            padding: const EdgeInsets.all(AppDimensions.space4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('The following important clauses may be missing:', style: AppTextStyles.bodyMedium),
                const SizedBox(height: AppDimensions.space3),
                ...result.missingClauses.map((clause) => Padding(
                  padding: const EdgeInsets.only(bottom: AppDimensions.space2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.warning_amber_outlined, color: AppColors.warning, size: 18),
                      const SizedBox(width: AppDimensions.space2),
                      Expanded(child: Text(clause, style: AppTextStyles.bodyMedium)),
                    ],
                  ),
                )).toList(),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.space4),
        ],

        if (result.suggestedImprovements.isNotEmpty) ...[
          Text('Suggested Improvements', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space3),
          AppCard(
            padding: const EdgeInsets.all(AppDimensions.space4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Consider adding or modifying:', style: AppTextStyles.bodyMedium),
                const SizedBox(height: AppDimensions.space3),
                ...result.suggestedImprovements.map((improvement) => Padding(
                  padding: const EdgeInsets.only(bottom: AppDimensions.space2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.lightbulb_outline, color: AppColors.info, size: 18),
                      const SizedBox(width: AppDimensions.space2),
                      Expanded(child: Text(improvement, style: AppTextStyles.bodyMedium)),
                    ],
                  ),
                )).toList(),
              ],
            ),
          ),
        ],

        const SizedBox(height: AppDimensions.space4),
        Row(
          children: [
            Expanded(
              child: AppButton.outline(
                text: 'Export Report',
                onPressed: () => _exportReport(),
                leadingIcon: const Icon(Icons.download),
              ),
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(
              child: AppButton.primary(
                text: 'Find Lawyer for Review',
                onPressed: () => context.push('/lawyers'),
                leadingIcon: const Icon(Icons.gavel),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAskQuestion() {
    final controller = TextEditingController();

    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ask a Question', style: AppTextStyles.titleMedium),
          const SizedBox(height: AppDimensions.space3),
          Text(
            'Ask specific questions about this document. Our AI will analyze and provide answers.',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
          ),
          const SizedBox(height: AppDimensions.space3),
          Row(
            children: [
              Expanded(
                child: TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                  cursorColor: AppColors.primaryGreen,
                                    controller: controller,
                  decoration: InputDecoration(
                    hintText: 'e.g., What are my obligations under clause 5?',
                    hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      borderSide: const BorderSide(color: AppColors.borderLight),
                    ),
                    filled: true,
                    fillColor: AppColors.cardBackground,
                  ),
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              AppButton.primary(
                text: 'Ask',
                isFullWidth: false,
                onPressed: () => _askQuestion(controller.text),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _InfoTag({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
          Text(value, style: AppTextStyles.labelSmall),
        ],
      ),
    );
  }

  Widget _RiskCard({required _RiskFlag risk}) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.space4),
      border: Border.all(color: risk.level.color.withValues(alpha: 0.3)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: risk.level.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                ),
                child: Text(
                  risk.level.displayName,
                  style: AppTextStyles.labelSmall.copyWith(color: risk.level.color),
                ),
              ),
              const Spacer(),
              if (risk.clauseReference != null)
                Text('Clause: ${risk.clauseReference}', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(risk.title, style: AppTextStyles.titleMedium),
          const SizedBox(height: AppDimensions.space2),
          Text(risk.description, style: AppTextStyles.bodyMedium),
          if (risk.recommendation != null) ...[
            const SizedBox(height: AppDimensions.space3),
            Container(
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: AppColors.infoLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, color: AppColors.info, size: 18),
                  const SizedBox(width: AppDimensions.space2),
                  Expanded(child: Text('Recommendation: ${risk.recommendation}', style: AppTextStyles.bodySmall.copyWith(color: AppColors.info))),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final image = await ImagePicker()
          .pickImage(source: source, imageQuality: 85);
      if (image == null) return;
      setState(() {
        _selectedFilePath = image.path;
        _selectedFileName = image.name;
        _analysisResult = null;
      });
    } catch (e) {
      _showMessage('Could not open ${source.name}: $e');
    }
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png', 'txt'],
      );
      final file = result?.files.single;
      if (file == null || file.path == null) return;
      setState(() {
        _selectedFilePath = file.path;
        _selectedFileName = file.name;
        _analysisResult = null;
      });
      if (file.extension?.toLowerCase() == 'txt') {
        _textController.text = await File(file.path!).readAsString();
      }
    } catch (e) {
      _showMessage('Could not pick file: $e');
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  /// On-device keyword analysis of the actual pasted/loaded text.
  /// This is a structured summary aid, not AI legal advice; connecting the
  /// LoRA inference endpoint (see AiLegalService) upgrades this step.
  Future<void> _analyzeDocument() async {
    final text = _textController.text.trim();
    if (text.length < 40) {
      _showMessage(
          'Please paste at least a few lines of document text first. Scanned images need OCR/backend to extract text automatically.');
      return;
    }
    setState(() => _isAnalyzing = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final lower = text.toLowerCase();
    String type = 'Legal Document';
    if (lower.contains('first information report') || lower.contains('fir')) {
      type = 'FIR / Police Report';
    } else if (lower.contains('agreement') || lower.contains('contract')) {
      type = 'Agreement / Contract';
    } else if (lower.contains('notice')) {
      type = 'Legal Notice';
    } else if (lower.contains('court') || lower.contains('petition')) {
      type = 'Court Document';
    } else if (lower.contains('rent') || lower.contains('tenant')) {
      type = 'Rent Agreement';
    }

    final dates = RegExp(
            r'\b\d{1,2}[-/ ](?:\d{1,2}|Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[a-z]*[-/ ]\d{2,4}\b',
            caseSensitive: false)
        .allMatches(text)
        .map((m) => m.group(0)!)
        .toSet()
        .take(5)
        .toList();
    final amounts = RegExp(r'(?:PKR|Rs\.?|rupees)\s*[\d,]+',
            caseSensitive: false)
        .allMatches(text)
        .map((m) => m.group(0)!)
        .toSet()
        .take(5)
        .toList();

    final risks = <_RiskFlag>[];
    void flag(bool hit, String title, String desc, RiskLevel level,
        String rec) {
      if (hit) {
        risks.add(_RiskFlag(
            id: '${risks.length + 1}',
            title: title,
            description: desc,
            level: level,
            recommendation: rec));
      }
    }

    flag(lower.contains('unlimited liability'), 'Unlimited liability',
        'The text mentions unlimited liability, which can expose a party to open-ended loss.',
        RiskLevel.high, 'Ask a lawyer about a liability cap.');
    flag(lower.contains('penalty') || lower.contains('fine'),
        'Penalty / fine clause',
        'A penalty or fine is mentioned. Check the amount, trigger and grace period.',
        RiskLevel.medium, 'Confirm the penalty is lawful and proportionate.');
    flag(lower.contains('terminate') || lower.contains('termination'),
        'Termination clause',
        'Termination rights are mentioned. Check notice period and grounds.',
        RiskLevel.medium, 'Make sure notice period and process are clear.');
    flag(!lower.contains('signature') && !lower.contains('signed'),
        'No signature mentioned',
        'The pasted text does not mention signatures or witnesses.',
        RiskLevel.low, 'Signed, witnessed copies are far easier to enforce.');

    final missing = <String>[
      if (!lower.contains('arbitration') && !lower.contains('court'))
        'Dispute resolution / jurisdiction',
      if (!lower.contains('governing law')) 'Governing law',
      if (dates.isEmpty) 'Clear dates (start, deadline, notice period)',
      if (amounts.isEmpty) 'Clear amounts / payment terms',
    ];

    final firstLines = text
        .split(RegExp(r'\n+'))
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .take(3)
        .join(' ');

    if (!mounted) return;
    setState(() {
      _analysisResult = _DocumentAnalysisResult(
        summary:
            'On-device summary of "${_selectedFileName ?? 'pasted text'}": $firstLines'
            '${amounts.isEmpty ? '' : ' Amounts mentioned: ${amounts.join(', ')}.'}'
            ' This is general information from keyword analysis, not legal advice.',
        documentType: type,
        keyParties: const ['See document text'],
        keyDates: dates.isEmpty ? const ['No dates detected'] : dates,
        obligations: amounts.isEmpty
            ? const ['No payment amounts detected']
            : amounts.map((a) => 'Amount mentioned: $a').toList(),
        risks: risks,
        missingClauses: missing,
        suggestedImprovements: const [
          'Have a qualified advocate review the original document',
          'Keep signed copies and CNIC copies of all parties',
          'Confirm dates, amounts and notice periods in writing',
        ],
      );
      _isAnalyzing = false;
    });
  }

  void _askQuestion(String question) {
    if (question.trim().isEmpty) return;
    context.push('/dashboard/ai-assistant');
    _showMessage('Ask this in the AI assistant: "$question"');
  }

  Future<void> _exportReport() async {
    final r = _analysisResult;
    if (r == null) return;
    final report = 'Document Analysis Report\n'
        'File: ${_selectedFileName ?? 'pasted text'}\n'
        'Type: ${r.documentType}\n\n${r.summary}\n\n'
        'Key dates: ${r.keyDates.join(', ')}\n'
        'Risks: ${r.risks.map((x) => x.title).join('; ')}\n'
        'Missing: ${r.missingClauses.join('; ')}\n\n'
        'General information only — not legal advice.';
    await Clipboard.setData(ClipboardData(text: report));
    _showMessage('Report copied to clipboard — paste it anywhere to save or share.');
  }

  Color _getFileTypeColor(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'pdf': return AppColors.error;
      case 'doc':
      case 'docx': return AppColors.info;
      case 'jpg':
      case 'jpeg':
      case 'png': return AppColors.success;
      default: return AppColors.textTertiary;
    }
  }

  IconData _getFileTypeIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    switch (ext) {
      case 'pdf': return Icons.picture_as_pdf;
      case 'doc':
      case 'docx': return Icons.description;
      case 'jpg':
      case 'jpeg':
      case 'png': return Icons.image;
      default: return Icons.insert_drive_file;
    }
  }
}

class _DocumentAnalysisResult {
  final String summary;
  final String documentType;
  final List<String> keyParties;
  final List<String> keyDates;
  final List<String> obligations;
  final List<_RiskFlag> risks;
  final List<String> missingClauses;
  final List<String> suggestedImprovements;

  _DocumentAnalysisResult({
    required this.summary,
    required this.documentType,
    required this.keyParties,
    required this.keyDates,
    required this.obligations,
    required this.risks,
    required this.missingClauses,
    required this.suggestedImprovements,
  });
}

class _RiskFlag {
  final String id;
  final String title;
  final String description;
  final RiskLevel level;
  final String? clauseReference;
  final String? recommendation;

  _RiskFlag({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    this.clauseReference,
    this.recommendation,
  });
}
