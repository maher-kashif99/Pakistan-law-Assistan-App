import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../models/case.dart';

class HireLawyerScreen extends StatefulWidget {
  final String lawyerId;

  const HireLawyerScreen({super.key, required this.lawyerId});

  @override
  State<HireLawyerScreen> createState() => _HireLawyerScreenState();
}

class _HireLawyerScreenState extends State<HireLawyerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  final _opposingPartyController = TextEditingController();

  CaseType _selectedCaseType = CaseType.civil;
  PriorityLevel _selectedUrgency = PriorityLevel.medium;
  CommunicationMode _selectedMode = CommunicationMode.chat;
  bool _agreedToTerms = false;
  bool _isLoading = false;
  List<String> _attachedDocuments = [];

  @override
  void dispose() {
    _descriptionController.dispose();
    _opposingPartyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lawyer = _getMockLawyer(widget.lawyerId);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Hire Lawyer', style: AppTextStyles.headlineMedium),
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
              AppCard(
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.softMint,
                      child: Text(
                        lawyer.name.split(' ').map((n) => n[0]).take(2).join(),
                        style: AppTextStyles.titleMedium.copyWith(
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lawyer.name, style: AppTextStyles.titleMedium),
                          Text(
                            lawyer.designation,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space2),
                          Text(
                            'PKR ${lawyer.consultationFee.toStringAsFixed(0)}/consultation',
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.space5),

              Text('Case Details', style: AppTextStyles.headlineSmall),
              const SizedBox(height: AppDimensions.space4),

              DropdownButtonFormField<CaseType>(
                value: _selectedCaseType,
                decoration: InputDecoration(
                  labelText: 'Case Type',
                  prefixIcon: const Icon(
                    Icons.category_outlined,
                    color: AppColors.primaryGreen,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                    borderSide: const BorderSide(
                      color: AppColors.primaryGreen,
                      width: 1.5,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.cardBackground,
                ),
                items: CaseType.values
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Text(type.displayName),
                      ),
                    )
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedCaseType = value!),
              ),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'Case Description',
                hint: 'Briefly describe your legal matter...',
                controller: _descriptionController,
                maxLines: 4,
                minLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please describe your case';
                  }
                  if (value.length < 20) {
                    return 'Please provide more details (at least 20 characters)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.space4),

              AppInputField(
                label: 'Opposing Party (Optional)',
                hint: 'Name of the other party involved',
                controller: _opposingPartyController,
              ),
              const SizedBox(height: AppDimensions.space4),

              Text('Urgency Level', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space2),
              SegmentedButton<PriorityLevel>(
                segments: PriorityLevel.values
                    .map(
                      (level) => ButtonSegment(
                        value: level,
                        label: Text(level.displayName),
                        icon: Icon(_getUrgencyIcon(level)),
                      ),
                    )
                    .toList(),
                selected: {_selectedUrgency},
                onSelectionChanged: (value) =>
                    setState(() => _selectedUrgency = value.first),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return _getUrgencyColor(
                        _selectedUrgency,
                      ).withValues(alpha: 0.1);
                    }
                    return AppColors.cardBackground;
                  }),
                  side: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return BorderSide(
                        color: _getUrgencyColor(_selectedUrgency),
                        width: 2,
                      );
                    }
                    return BorderSide(color: AppColors.borderLight);
                  }),
                ),
              ),
              const SizedBox(height: AppDimensions.space4),

              Text('Preferred Communication', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space2),
              SegmentedButton<CommunicationMode>(
                segments: CommunicationMode.values
                    .map(
                      (mode) => ButtonSegment(
                        value: mode,
                        label: Text(mode.displayName),
                        icon: Icon(mode.icon),
                      ),
                    )
                    .toList(),
                selected: {_selectedMode},
                onSelectionChanged: (value) =>
                    setState(() => _selectedMode = value.first),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return AppColors.softMint;
                    }
                    return AppColors.cardBackground;
                  }),
                  side: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return BorderSide(
                        color: AppColors.primaryGreen,
                        width: 2,
                      );
                    }
                    return BorderSide(color: AppColors.borderLight);
                  }),
                ),
              ),
              const SizedBox(height: AppDimensions.space4),

              Text(
                'Supporting Documents (Optional)',
                style: AppTextStyles.titleMedium,
              ),
              const SizedBox(height: AppDimensions.space2),
              _buildDocumentAttachment(),
              const SizedBox(height: AppDimensions.space5),

              AppCard(
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Fee Summary', style: AppTextStyles.titleMedium),
                    const SizedBox(height: AppDimensions.space3),
                    _FeeRow(
                      label: 'Initial Consultation',
                      amount: lawyer.consultationFee,
                    ),
                    _FeeRow(
                      label: 'Retainer Fee (Est.)',
                      amount: lawyer.consultationFee * 3,
                    ),
                    const Divider(height: AppDimensions.space4),
                    _FeeRow(
                      label: 'Total Estimated',
                      amount: lawyer.consultationFee * 4,
                      isTotal: true,
                    ),
                    const SizedBox(height: AppDimensions.space2),
                    Text(
                      'Note: Final fees depend on case complexity. Detailed engagement letter will be provided.',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.space5),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    onChanged: (value) =>
                        setState(() => _agreedToTerms = value ?? false),
                    activeColor: AppColors.primaryGreen,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.bodySmall,
                          children: [
                            const TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms of Engagement',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primaryGreen,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            const TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primaryGreen,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            const TextSpan(
                              text:
                                  '. I understand this initiates a formal lawyer-client relationship.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.space5),

              AppButton.primary(
                text: 'Send Hire Request',
                isLoading: _isLoading,
                onPressed: _agreedToTerms ? _submitHireRequest : null,
              ),
              const SizedBox(height: AppDimensions.space4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentAttachment() {
    return Column(
      children: [
        OutlinedButton.icon(
          onPressed: _pickDocuments,
          icon: const Icon(
            Icons.cloud_upload_outlined,
            color: AppColors.primaryGreen,
          ),
          label: Text(
            'Attach Documents',
            style: AppTextStyles.labelMedium.copyWith(
              color: AppColors.primaryGreen,
            ),
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            side: BorderSide(color: AppColors.borderLight),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
          ),
        ),
        if (_attachedDocuments.isNotEmpty) ...[
          const SizedBox(height: AppDimensions.space3),
          Wrap(
            spacing: AppDimensions.space2,
            runSpacing: AppDimensions.space2,
            children: _attachedDocuments
                .map(
                  (doc) => Chip(
                    label: Text(doc, style: AppTextStyles.caption),
                    deleteIcon: const Icon(Icons.close, size: 14),
                    onDeleted: () =>
                        setState(() => _attachedDocuments.remove(doc)),
                    backgroundColor: AppColors.softMint,
                    side: BorderSide.none,
                    labelStyle: AppTextStyles.caption.copyWith(
                      color: AppColors.primaryGreen,
                    ),
                  ),
                )
                .toList(),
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

  void _submitHireRequest() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Hire request submitted. Payment integration is disabled.',
          ),
          duration: Duration(seconds: 3),
        ),
      );
      context.go('/lawyers/profile/${widget.lawyerId}');
    }
    setState(() => _isLoading = false);
  }

  IconData _getUrgencyIcon(PriorityLevel level) {
    switch (level) {
      case PriorityLevel.low:
        return Icons.arrow_downward;
      case PriorityLevel.medium:
        return Icons.remove;
      case PriorityLevel.high:
        return Icons.arrow_upward;
      case PriorityLevel.urgent:
        return Icons.priority_high;
    }
  }

  Color _getUrgencyColor(PriorityLevel level) {
    switch (level) {
      case PriorityLevel.low:
        return AppColors.success;
      case PriorityLevel.medium:
        return AppColors.info;
      case PriorityLevel.high:
        return AppColors.warning;
      case PriorityLevel.urgent:
        return AppColors.error;
    }
  }

  _MockLawyer _getMockLawyer(String id) {
    return _MockLawyer(
      id: id,
      name: 'Barrister Ahmed Hassan',
      designation: 'Senior Advocate Supreme Court',
      consultationFee: 15000,
    );
  }
}

class _FeeRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isTotal;

  const _FeeRow({
    required this.label,
    required this.amount,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.titleMedium
                : AppTextStyles.bodyMedium,
          ),
          Text(
            'PKR ${amount.toStringAsFixed(0)}',
            style: isTotal
                ? AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primaryGreen,
                  )
                : AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }
}

enum CommunicationMode { chat, call, video, inPerson }

extension CommunicationModeExtension on CommunicationMode {
  String get displayName {
    switch (this) {
      case CommunicationMode.chat:
        return 'Chat';
      case CommunicationMode.call:
        return 'Phone Call';
      case CommunicationMode.video:
        return 'Video Call';
      case CommunicationMode.inPerson:
        return 'In Person';
    }
  }

  IconData get icon {
    switch (this) {
      case CommunicationMode.chat:
        return Icons.chat_bubble_outline;
      case CommunicationMode.call:
        return Icons.phone_outlined;
      case CommunicationMode.video:
        return Icons.videocam_outlined;
      case CommunicationMode.inPerson:
        return Icons.location_on_outlined;
    }
  }
}

class _MockLawyer {
  final String id;
  final String name;
  final String designation;
  final double consultationFee;

  _MockLawyer({
    required this.id,
    required this.name,
    required this.designation,
    required this.consultationFee,
  });
}
