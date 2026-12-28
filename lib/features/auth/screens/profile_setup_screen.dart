import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/services/local_db.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../models/user.dart';
import '../../../providers/app_providers.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  static const List<String> _languages = ['English', 'Urdu'];
  static const List<String> _legalInterests = [
    'Criminal',
    'Civil',
    'Family',
    'Property',
    'Tax',
    'Corporate',
    'Labour',
    'Constitutional',
    'Cyber Crime',
  ];

  final _formKey = GlobalKey<FormState>();
  final _cityController = TextEditingController();
  final _licenseController = TextEditingController();
  final _specializationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _feeController = TextEditingController();

  File? _profileImage;
  String _selectedLanguage = 'English';
  DateTime? _selectedDate;
  List<String> _selectedInterests = [];
  bool _isLoading = false;
  bool _isLawyer = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  void _loadUser() {
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    _isLawyer = user.role == UserRole.lawyer;
    _cityController.text = user.city ?? '';
    if (_languages.contains(user.preferredLanguage)) {
      _selectedLanguage = user.preferredLanguage!;
    }
    _selectedDate = user.dateOfBirth;
    _selectedInterests = List<String>.of(user.legalInterests ?? <String>[]);
    _licenseController.text = user.barCouncilNumber ?? '';
    _specializationController.text = user.specialization ?? '';
    _experienceController.text = user.yearsOfExperience?.toString() ?? '';
    _feeController.text = user.consultationFee?.toStringAsFixed(0) ?? '';
  }

  @override
  void dispose() {
    _cityController.dispose();
    _licenseController.dispose();
    _specializationController.dispose();
    _experienceController.dispose();
    _feeController.dispose();
    super.dispose();
  }

  String get _homeRoute => _isLawyer ? '/lawyer/dashboard' : '/dashboard';

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1024,
    );
    if (image != null && mounted) {
      setState(() => _profileImage = File(image.path));
    }
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(DateTime.now().year - 25),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    if (date != null && mounted) {
      setState(() => _selectedDate = date);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_outline_rounded,
              color: AppColors.white,
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (_isLoading) return;
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final user = ref.read(currentUserProvider);
    if (user == null) {
      _showMessage('Please log in again.', isError: true);
      return;
    }

    setState(() => _isLoading = true);

    final userNotifier = ref.read(currentUserProvider.notifier);
    final city = _cityController.text.trim();
    final license = _licenseController.text.trim();
    final specialization = _specializationController.text.trim();
    final experience = int.tryParse(_experienceController.text.trim());
    final fee = double.tryParse(_feeController.text.trim());
    final interests = List<String>.of(_selectedInterests);

    try {
      final updates = <String, dynamic>{
        'city': city,
        'preferred_language': _selectedLanguage,
        'date_of_birth': _selectedDate?.toIso8601String(),
        'legal_interests': interests,
        if (_isLawyer) ...{
          'bar_council_number': license,
          'specialization': specialization,
          'years_of_experience': experience ?? 0,
          'consultation_fee': fee ?? 0.0,
        },
      };

      await ref
          .read(localDbProvider)
          .update(LocalDatabase.users, user.id, updates);

      userNotifier.updateUser(
        user.copyWith(
          city: city,
          preferredLanguage: _selectedLanguage,
          dateOfBirth: _selectedDate,
          legalInterests: interests,
          barCouncilNumber: _isLawyer ? license : null,
          specialization: _isLawyer ? specialization : null,
          yearsOfExperience: _isLawyer ? experience : null,
          consultationFee: _isLawyer ? fee : null,
        ),
      );

      if (mounted) {
        _showMessage('Profile saved successfully!');
        context.go(_homeRoute);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Profile save error: $e');
      if (mounted) {
        _showMessage(
          'Could not save your profile. Please try again.',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String? _requiredField(String? value, String message) {
    return value == null || value.trim().isEmpty ? message : null;
  }

  InputDecoration _decoration(String label, IconData icon) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: AppColors.primaryGreen),
      filled: true,
      fillColor: AppColors.cardBackground,
      enabledBorder: border(AppColors.borderInput),
      focusedBorder: border(AppColors.primaryGreen, 1.5),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space2),
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
            ),
            child: Icon(icon, size: 20, color: AppColors.primaryGreen),
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(child: Text(title, style: AppTextStyles.headlineSmall)),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final image = _profileImage;

    return Center(
      child: Semantics(
        button: true,
        label: 'Choose profile photo',
        child: GestureDetector(
          onTap: _pickImage,
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.space1),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                  boxShadow: AppDimensions.shadowMedium,
                ),
                child: CircleAvatar(
                  radius: 52,
                  backgroundColor: AppColors.softMint,
                  backgroundImage: image != null ? FileImage(image) : null,
                  child: image == null
                      ? const Icon(
                          Icons.person_rounded,
                          size: 56,
                          color: AppColors.primaryGreen,
                        )
                      : null,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(AppDimensions.space2),
                  decoration: BoxDecoration(
                    color: AppColors.goldAccent,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.photo_camera_rounded,
                    size: 18,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBasicInfo() {
    final date = _selectedDate;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(Icons.badge_rounded, 'Basic Information'),
        AppInputField(
          label: 'City',
          hint: 'Enter your city',
          controller: _cityController,
          textCapitalization: TextCapitalization.words,
          prefixIcon: const Icon(Icons.location_city_rounded),
          validator: (value) => _requiredField(value, 'Please enter your city'),
        ),
        const SizedBox(height: AppDimensions.space4),
        DropdownButtonFormField<String>(
          value: _selectedLanguage,
          decoration: _decoration(
            'Preferred Language',
            Icons.translate_rounded,
          ),
          items: _languages
              .map((lang) => DropdownMenuItem(value: lang, child: Text(lang)))
              .toList(),
          onChanged: (value) {
            if (value != null) setState(() => _selectedLanguage = value);
          },
        ),
        const SizedBox(height: AppDimensions.space4),
        InkWell(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          child: InputDecorator(
            decoration: _decoration('Date of Birth', Icons.cake_rounded),
            child: Text(
              date != null
                  ? '${date.day}/${date.month}/${date.year}'
                  : 'Select date',
              style: date != null
                  ? AppTextStyles.bodyLarge
                  : AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textHint,
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInterests() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(Icons.interests_rounded, 'Legal Interests'),
        Wrap(
          spacing: AppDimensions.space2,
          runSpacing: AppDimensions.space2,
          children: _legalInterests.map((interest) {
            final isSelected = _selectedInterests.contains(interest);
            return FilterChip(
              label: Text(interest),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedInterests.add(interest);
                  } else {
                    _selectedInterests.remove(interest);
                  }
                });
              },
              selectedColor: AppColors.softMint,
              checkmarkColor: AppColors.primaryGreen,
              backgroundColor: AppColors.cardBackground,
              side: BorderSide(
                color: isSelected
                    ? AppColors.primaryGreen
                    : AppColors.borderMedium,
              ),
              labelStyle: AppTextStyles.bodyMedium.copyWith(
                color: isSelected
                    ? AppColors.primaryGreen
                    : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLawyerDetails() {
    const gap = SizedBox(height: AppDimensions.space4);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(Icons.gavel_rounded, 'Lawyer Details'),
        AppInputField(
          label: 'Bar Council License Number',
          hint: 'e.g., PBC-12345',
          controller: _licenseController,
          prefixIcon: const Icon(Icons.verified_user_rounded),
          validator: (value) =>
              _requiredField(value, 'Please enter your license number'),
        ),
        gap,
        AppInputField(
          label: 'Specialization',
          hint: 'e.g., Criminal, Family Law',
          controller: _specializationController,
          textCapitalization: TextCapitalization.words,
          prefixIcon: const Icon(Icons.account_balance_rounded),
          validator: (value) =>
              _requiredField(value, 'Please enter your specialization'),
        ),
        gap,
        AppInputField(
          label: 'Years of Experience',
          hint: 'e.g., 10',
          controller: _experienceController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          prefixIcon: const Icon(Icons.work_history_rounded),
          validator: (value) {
            final years = int.tryParse(value?.trim() ?? '');
            if (years == null || years > 70) {
              return 'Enter experience in years';
            }
            return null;
          },
        ),
        gap,
        AppInputField(
          label: 'Consultation Fee (PKR)',
          hint: 'e.g., 5000',
          controller: _feeController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          prefixIcon: const Icon(Icons.payments_rounded),
          validator: (value) {
            final fee = int.tryParse(value?.trim() ?? '');
            if (fee == null || fee <= 0) {
              return 'Enter your consultation fee';
            }
            return null;
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const sectionGap = SizedBox(height: AppDimensions.space8);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPaddingHorizontal,
            vertical: AppDimensions.screenPaddingVertical,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => context.canPop()
                        ? context.pop()
                        : context.go(_homeRoute),
                    tooltip: 'Back',
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.space3),
                FadeSlideIn(
                  child: Column(
                    children: [
                      _buildAvatar(),
                      const SizedBox(height: AppDimensions.space5),
                      const Text(
                        'Complete Your Profile',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.displayMedium,
                      ),
                      const SizedBox(height: AppDimensions.space2),
                      Text(
                        'Help us personalize your experience',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                sectionGap,
                FadeSlideIn(order: 1, child: _buildBasicInfo()),
                sectionGap,
                FadeSlideIn(order: 2, child: _buildInterests()),
                if (_isLawyer) ...[
                  sectionGap,
                  FadeSlideIn(order: 3, child: _buildLawyerDetails()),
                ],
                sectionGap,
                AppButton.primary(
                  text: 'Save & Continue',
                  isLoading: _isLoading,
                  onPressed: _saveProfile,
                ),
                const SizedBox(height: AppDimensions.space3),
                AppButton.outline(
                  text: 'Skip for Now',
                  onPressed: () => context.go(_homeRoute),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
