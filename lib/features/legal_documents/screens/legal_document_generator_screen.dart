import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../models/document.dart';

class LegalDocumentGeneratorScreen extends StatefulWidget {
  final DocumentTemplateType documentType;

  const LegalDocumentGeneratorScreen({super.key, required this.documentType});

  @override
  State<LegalDocumentGeneratorScreen> createState() => _LegalDocumentGeneratorScreenState();
}

class _LegalDocumentGeneratorScreenState extends State<LegalDocumentGeneratorScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  int _currentStep = 0;
  String _selectedLanguage = 'English';
  String _selectedTone = 'Formal';
  bool _isGenerating = false;

  final List<String> _languages = ['English', 'Urdu'];
  final List<String> _tones = ['Formal', 'Standard', 'Simple'];

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    final fields = _getFormFields();
    for (final field in fields) {
      _controllers[field.key] = TextEditingController();
    }
  }

  List<_FormField> _getFormFields() {
    switch (widget.documentType) {
      case DocumentTemplateType.affidavit:
        return [
          _FormField(key: 'deponent_name', label: 'Deponent Full Name', hint: 'Your full name', required: true),
          _FormField(key: 'deponent_cnic', label: 'CNIC Number', hint: '12345-1234567-1', required: true),
          _FormField(key: 'deponent_address', label: 'Address', hint: 'Complete residential address', required: true, maxLines: 2),
          _FormField(key: 'affidavit_purpose', label: 'Purpose of Affidavit', hint: 'e.g., Proof of residence, Name change, etc.', required: true, maxLines: 3),
          _FormField(key: 'facts', label: 'Facts to Declare', hint: 'State the facts you are declaring under oath', required: true, maxLines: 5),
        ];
      case DocumentTemplateType.powerOfAttorney:
        return [
          _FormField(key: 'principal_name', label: 'Principal Full Name', hint: 'Your full name', required: true),
          _FormField(key: 'principal_cnic', label: 'Principal CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'principal_address', label: 'Principal Address', hint: 'Complete address', required: true, maxLines: 2),
          _FormField(key: 'attorney_name', label: 'Attorney Full Name', hint: 'Person you are authorizing', required: true),
          _FormField(key: 'attorney_cnic', label: 'Attorney CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'attorney_address', label: 'Attorney Address', hint: 'Complete address', required: true, maxLines: 2),
          _FormField(key: 'powers', label: 'Powers Granted', hint: 'List specific powers (e.g., sell property, sign documents, represent in court)', required: true, maxLines: 4),
          _FormField(key: 'duration', label: 'Duration', hint: 'e.g., Until revoked, 1 year, specific date', required: true),
        ];
      case DocumentTemplateType.legalNotice:
        return [
          _FormField(key: 'sender_name', label: 'Sender Name', hint: 'Your full name', required: true),
          _FormField(key: 'sender_address', label: 'Sender Address', hint: 'Complete address', required: true, maxLines: 2),
          _FormField(key: 'recipient_name', label: 'Recipient Name', hint: 'Person/entity being notified', required: true),
          _FormField(key: 'recipient_address', label: 'Recipient Address', hint: 'Complete address', required: true, maxLines: 2),
          _FormField(key: 'subject', label: 'Subject of Notice', hint: 'e.g., Demand for payment, Breach of contract', required: true),
          _FormField(key: 'facts', label: 'Background Facts', hint: 'Describe the events leading to this notice', required: true, maxLines: 4),
          _FormField(key: 'demand', label: 'Specific Demand', hint: 'What action you are demanding', required: true, maxLines: 3),
          _FormField(key: 'deadline_days', label: 'Deadline (Days)', hint: 'e.g., 15, 30', required: true, keyboardType: TextInputType.number),
        ];
      case DocumentTemplateType.rentAgreement:
        return [
          _FormField(key: 'landlord_name', label: 'Landlord Name', hint: 'Full name', required: true),
          _FormField(key: 'landlord_cnic', label: 'Landlord CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'tenant_name', label: 'Tenant Name', hint: 'Full name', required: true),
          _FormField(key: 'tenant_cnic', label: 'Tenant CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'property_address', label: 'Property Address', hint: 'Complete address of rental property', required: true, maxLines: 2),
          _FormField(key: 'monthly_rent', label: 'Monthly Rent (PKR)', hint: 'e.g., 50000', required: true, keyboardType: TextInputType.number),
          _FormField(key: 'security_deposit', label: 'Security Deposit (PKR)', hint: 'e.g., 100000', required: true, keyboardType: TextInputType.number),
          _FormField(key: 'duration_months', label: 'Duration (Months)', hint: 'e.g., 11, 12', required: true, keyboardType: TextInputType.number),
          _FormField(key: 'start_date', label: 'Start Date', hint: 'DD/MM/YYYY', required: true),
          _FormField(key: 'special_terms', label: 'Special Terms (Optional)', hint: 'Any additional clauses', maxLines: 3),
        ];
      case DocumentTemplateType.willTestament:
        return [
          _FormField(key: 'testator_name', label: 'Testator Full Name', hint: 'Your full name', required: true),
          _FormField(key: 'testator_cnic', label: 'Testator CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'testator_address', label: 'Testator Address', hint: 'Complete address', required: true, maxLines: 2),
          _FormField(key: 'executor_name', label: 'Executor Name', hint: 'Person who will execute the will', required: true),
          _FormField(key: 'executor_cnic', label: 'Executor CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'beneficiaries', label: 'Beneficiaries', hint: 'List: Name, CNIC, Relationship, Share %', required: true, maxLines: 5),
          _FormField(key: 'assets', label: 'Assets to Distribute', hint: 'Property, bank accounts, investments, etc.', required: true, maxLines: 4),
          _FormField(key: 'special_instructions', label: 'Special Instructions (Optional)', hint: 'Burial wishes, charitable donations, etc.', maxLines: 3),
        ];
      default:
        return [
          _FormField(key: 'party1_name', label: 'Party 1 Name', hint: 'Full name', required: true),
          _FormField(key: 'party1_cnic', label: 'Party 1 CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'party2_name', label: 'Party 2 Name', hint: 'Full name', required: true),
          _FormField(key: 'party2_cnic', label: 'Party 2 CNIC', hint: '12345-1234567-1', required: true),
          _FormField(key: 'agreement_details', label: 'Agreement Details', hint: 'Describe the terms and conditions', required: true, maxLines: 5),
        ];
    }
  }

  List<_FormField> _getFieldsForStep(int step) {
    final fields = _getFormFields();
    final fieldsPerStep = 3;
    final start = step * fieldsPerStep;
    final end = (start + fieldsPerStep).clamp(0, fields.length);
    return fields.sublist(start, end);
  }

  int get _totalSteps => (_getFormFields().length / 3).ceil();

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fields = _getFieldsForStep(_currentStep);
    final totalSteps = _totalSteps;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.documentType.displayName, style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
              child: Column(
                children: [
                  Row(
                    children: List.generate(totalSteps, (index) {
                      final isActive = index <= _currentStep;
                      return Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 4,
                                color: isActive ? AppColors.primaryGreen : AppColors.divider,
                              ),
                            ),
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: isActive ? AppColors.primaryGreen : AppColors.cardBackground,
                                border: Border.all(color: isActive ? AppColors.primaryGreen : AppColors.borderLight, width: 2),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: index < _currentStep
                                    ? const Icon(Icons.check, color: Colors.white, size: 14)
                                    : Text('${index + 1}', style: AppTextStyles.labelSmall.copyWith(color: isActive ? AppColors.primaryGreen : AppColors.textTertiary)),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: AppDimensions.space2),
                  Text(
                    'Step ${_currentStep + 1} of $totalSteps',
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space4),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingHorizontal),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedLanguage,
                      decoration: InputDecoration(
                        labelText: 'Language',
                        prefixIcon: const Icon(Icons.language, color: AppColors.primaryGreen),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.borderLight)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.borderLight)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5)),
                        filled: true,
                        fillColor: AppColors.cardBackground,
                      ),
                      items: _languages.map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                      onChanged: (value) => setState(() => _selectedLanguage = value!),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space3),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedTone,
                      decoration: InputDecoration(
                        labelText: 'Tone',
                        prefixIcon: const Icon(Icons.format_color_text, color: AppColors.primaryGreen),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.borderLight)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.borderLight)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium), borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5)),
                        filled: true,
                        fillColor: AppColors.cardBackground,
                      ),
                      items: _tones.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (value) => setState(() => _selectedTone = value!),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space4),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPaddingHorizontal),
                child: Column(
                  children: fields.map((field) => _buildField(field)).toList(),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: AppButton.outline(
                        text: 'Previous',
                        onPressed: () => setState(() => _currentStep--),
                      ),
                    )
                  else
                    const Expanded(child: SizedBox()),
                  if (_currentStep > 0) const SizedBox(width: AppDimensions.space3),
                  Expanded(
                    child: AppButton.primary(
                      text: _currentStep == totalSteps - 1 ? 'Generate Document' : 'Next',
                      isLoading: _isGenerating,
                      onPressed: _currentStep == totalSteps - 1 ? _generateDocument : () => setState(() => _currentStep++),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  Widget _buildField(_FormField field) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: AppInputField(
        label: field.label,
        hint: field.hint,
        controller: _controllers[field.key],
        maxLines: field.maxLines ?? 1,
        keyboardType: field.keyboardType,
        validator: field.required
            ? (value) {
                if (value == null || value.isEmpty) {
                  return '${field.label} is required';
                }
                return null;
              }
            : null,
      ),
    );
  }

  void _generateDocument() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isGenerating = true);
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      final formData = <String, dynamic>{};
      for (final entry in _controllers.entries) {
        formData[entry.key] = entry.value.text;
      }

      context.push('/documents/preview/new', extra: {
        'documentType': widget.documentType,
        'formData': formData,
        'language': _selectedLanguage,
        'tone': _selectedTone,
      });
    }
    setState(() => _isGenerating = false);
  }
}

class _FormField {
  final String key;
  final String label;
  final String hint;
  final bool required;
  final int maxLines;
  final TextInputType? keyboardType;

  _FormField({
    required this.key,
    required this.label,
    required this.hint,
    this.required = false,
    this.maxLines = 1,
    this.keyboardType,
  });
}