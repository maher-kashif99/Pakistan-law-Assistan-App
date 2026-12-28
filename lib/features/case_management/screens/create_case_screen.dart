import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../models/case.dart';
import '../../../providers/app_providers.dart';

class CreateCaseScreen extends ConsumerStatefulWidget {
  const CreateCaseScreen({super.key});

  @override
  ConsumerState<CreateCaseScreen> createState() => _CreateCaseScreenState();
}

class _CreateCaseScreenState extends ConsumerState<CreateCaseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _courtController = TextEditingController();
  final _cityController = TextEditingController();
  final _opposingPartyController = TextEditingController();
  final _opposingLawyerController = TextEditingController();

  CaseType _selectedType = CaseType.civil;
  PriorityLevel _selectedPriority = PriorityLevel.medium;
  DateTime? _hearingDate;
  String? _selectedLawyerId;
  List<String> _attachedDocuments = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _courtController.dispose();
    _cityController.dispose();
    _opposingPartyController.dispose();
    _opposingLawyerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hiredLawyersAsync = ref.watch(userCasesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Create New Case', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Case Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildCaseTypeSelector(),
              const SizedBox(height: AppDimensions.space5),

              Text('Case Details', style: AppTextStyles.headlineSmall),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'Case Title',
                hint: 'e.g., Property Dispute - Gulberg Lahore',
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a case title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'Court',
                hint: 'e.g., Lahore High Court, District Court Islamabad',
                controller: _courtController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the court name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'City',
                hint: 'e.g., Lahore, Karachi, Islamabad',
                controller: _cityController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the city';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.space4),

              AppTextArea(
                label: 'Case Description',
                hint: 'Describe the legal matter, facts, and what you hope to achieve...',
                controller: _descriptionController,
                maxLines: 5,
                minLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please describe your case';
                  }
                  if (value.length < 30) {
                    return 'Please provide more details (at least 30 characters)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.space5),

              Text('Opposing Party', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),

              AppInputField(
                label: 'Opposing Party Name',
                hint: 'Name of the other party',
                controller: _opposingPartyController,
              ),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'Opposing Lawyer (Optional)',
                hint: 'Name of opposing counsel if known',
                controller: _opposingLawyerController,
              ),
              const SizedBox(height: AppDimensions.space5),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Next Hearing Date (Optional)', style: AppTextStyles.titleMedium),
                        const SizedBox(height: AppDimensions.space3),
                        InkWell(
                          onTap: _pickHearingDate,
                          child: InputDecorator(
                            decoration: InputDecoration(
                              hintText: _hearingDate == null ? 'Select date' : DateFormat('EEE, MMM d, yyyy').format(_hearingDate!),
                              hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                              prefixIcon: const Icon(Icons.calendar_today, color: AppColors.primaryGreen),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                                borderSide: const BorderSide(color: AppColors.borderLight),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                                borderSide: const BorderSide(color: AppColors.borderLight),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                                borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
                              ),
                              filled: true,
                              fillColor: AppColors.cardBackground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Priority', style: AppTextStyles.titleMedium),
                        const SizedBox(height: AppDimensions.space3),
                        DropdownButtonFormField<PriorityLevel>(
                          value: _selectedPriority,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.flag_outlined, color: AppColors.primaryGreen),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              borderSide: const BorderSide(color: AppColors.borderLight),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              borderSide: const BorderSide(color: AppColors.borderLight),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
                            ),
                            filled: true,
                            fillColor: AppColors.cardBackground,
                          ),
                          items: PriorityLevel.values.map((level) => DropdownMenuItem(
                            value: level,
                            child: Text(level.displayName),
                          )).toList(),
                          onChanged: (value) => setState(() => _selectedPriority = value!),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.space5),

              Text('Assign Lawyer (Optional)', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildLawyerSelector(),
              const SizedBox(height: AppDimensions.space5),

              Text('Initial Documents (Optional)', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildDocumentAttachment(),
              const SizedBox(height: AppDimensions.space6),

              AppButton.primary(
                text: 'Save Case',
                isLoading: _isLoading,
                onPressed: _submitCase,
              ),
              const SizedBox(height: AppDimensions.space4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCaseTypeSelector() {
    return Wrap(
      spacing: AppDimensions.space2,
      runSpacing: AppDimensions.space2,
      children: CaseType.values.map((type) {
        final isSelected = _selectedType == type;
        return ChoiceChip(
          label: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_getCaseTypeIcon(type), size: 16, color: isSelected ? Colors.white : _getCaseTypeColor(type)),
              const SizedBox(width: 6),
              Text(type.displayName),
            ],
          ),
          selected: isSelected,
          onSelected: (_) => setState(() => _selectedType = type),
          selectedColor: _getCaseTypeColor(type),
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : _getCaseTypeColor(type),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
          backgroundColor: AppColors.cardBackground,
          side: BorderSide(color: isSelected ? _getCaseTypeColor(type) : AppColors.borderLight),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusRound)),
        );
      }).toList(),
    );
  }

  Widget _buildLawyerSelector() {
    final hiredLawyers = [
      _HiredLawyer(id: '1', name: 'Barrister Ahmed Hassan', specialization: 'Constitutional, Civil'),
      _HiredLawyer(id: '2', name: 'Advocate Sarah Malik', specialization: 'Family, Divorce'),
    ];

    return DropdownButtonFormField<String>(
      value: _selectedLawyerId,
      decoration: InputDecoration(
        hintText: 'Select a hired lawyer or leave unassigned',
        prefixIcon: const Icon(Icons.person_outline, color: AppColors.primaryGreen),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
        ),
        filled: true,
        fillColor: AppColors.cardBackground,
      ),
      items: [
        const DropdownMenuItem(value: null, child: Text('No lawyer assigned')),
        ...hiredLawyers.map((l) => DropdownMenuItem(value: l.id, child: Text('${l.name} - ${l.specialization}'))),
      ],
      onChanged: (value) => setState(() => _selectedLawyerId = value),
    );
  }

  Widget _buildDocumentAttachment() {
    return Column(
      children: [
        OutlinedButton.icon(
          onPressed: _pickDocuments,
          icon: const Icon(Icons.cloud_upload_outlined, color: AppColors.primaryGreen),
          label: Text('Attach Documents', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryGreen)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: BorderSide(color: AppColors.borderLight),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
          ),
        ),
        if (_attachedDocuments.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.space3),
          Wrap(
            spacing: AppDimensions.space2,
            runSpacing: AppDimensions.space2,
            children: _attachedDocuments.map((doc) => Chip(
              label: Text(doc, style: AppTextStyles.caption),
              deleteIcon: const Icon(Icons.close, size: 14),
              onDeleted: () => setState(() => _attachedDocuments.remove(doc)),
              backgroundColor: AppColors.softMint,
              side: BorderSide.none,
              labelStyle: AppTextStyles.caption.copyWith(color: AppColors.primaryGreen),
            )).toList(),
          ),
        ],
      ],
    );
  }

  void _pickDocuments() {
    setState(() {
      _attachedDocuments.add('Document_${_attachedDocuments.length + 1}.pdf');
    });
  }

  void _pickHearingDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _hearingDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _hearingDate = date);
    }
  }

  void _submitCase() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Case created successfully!')),
      );
      context.go('/cases');
    }
    setState(() => _isLoading = false);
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

  IconData _getCaseTypeIcon(CaseType type) {
    switch (type) {
      case CaseType.criminal: return Icons.shield;
      case CaseType.civil: return Icons.gavel;
      case CaseType.family: return Icons.family_restroom;
      case CaseType.property: return Icons.home;
      case CaseType.tax: return Icons.receipt;
      case CaseType.corporate: return Icons.business;
      case CaseType.labour: return Icons.work;
      case CaseType.constitutional: return Icons.balance;
      case CaseType.cyberCrime: return Icons.computer;
      case CaseType.other: return Icons.folder;
    }
  }
}

class _HiredLawyer {
  final String id;
  final String name;
  final String specialization;

  _HiredLawyer({required this.id, required this.name, required this.specialization});
}