import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_input_field.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/modern_avatar.dart';
import '../../../models/user.dart';
import '../../../providers/app_providers.dart';

class RegistrationScreen extends ConsumerStatefulWidget {
  const RegistrationScreen({super.key});

  @override
  ConsumerState<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends ConsumerState<RegistrationScreen> {
  static final RegExp _nameCharacters = RegExp(
    r"[\p{L}\p{M}\s.'\-]",
    unicode: true,
  );
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$');

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptedTerms = false;
  bool _isLawyer = false;
  bool _isLoading = false;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _licenseController = TextEditingController();
  final _specializationController = TextEditingController();
  final _cityController = TextEditingController();
  final _experienceController = TextEditingController();
  final _feeController = TextEditingController();
  final _bioController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _dialCode = '92';
  String _localPhoneNumber = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _licenseController.dispose();
    _specializationController.dispose();
    _cityController.dispose();
    _experienceController.dispose();
    _feeController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        ),
      ),
    );
  }

  Future<void> _register() async {
    if (_isLoading) return;
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;
    if (_localPhoneNumber.isEmpty) {
      _showMessage('Please enter your phone number', isError: true);
      return;
    }
    if (!_acceptedTerms) {
      _showMessage('Please accept the Terms & Privacy Policy');
      return;
    }

    setState(() => _isLoading = true);

    final email = _emailController.text.trim();
    final bio = _bioController.text.trim();

    try {
      await ref
          .read(authProvider.notifier)
          .signUpWithEmail(
            email,
            _passwordController.text,
            _nameController.text.trim(),
            '+$_dialCode$_localPhoneNumber',
            _isLawyer ? UserRole.lawyer : UserRole.customer,
            barCouncilNumber: _isLawyer ? _licenseController.text.trim() : null,
            specialization: _isLawyer
                ? _specializationController.text.trim()
                : null,
            city: _cityController.text.trim(),
            yearsOfExperience: _isLawyer
                ? int.tryParse(_experienceController.text.trim())
                : null,
            consultationFee: _isLawyer
                ? double.tryParse(_feeController.text.trim())
                : null,
            bio: _isLawyer && bio.isNotEmpty ? bio : null,
          );

      if (mounted) {
        context.go('/otp', extra: {'contact': email, 'isRegistration': true});
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Registration error: $e');
      if (mounted) {
        _showMessage(
          'Registration failed. Please check your details and try again.',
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

  OutlineInputBorder _phoneBorder(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  Widget _visibilityToggle(bool obscured, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      tooltip: obscured ? 'Show password' : 'Hide password',
      icon: Icon(
        obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: AppColors.textTertiary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const fieldGap = SizedBox(height: 18);
    final mutedText = AppTextStyles.bodyMedium.copyWith(
      color: AppColors.textSecondary,
    );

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => context.go('/welcome'),
                  tooltip: 'Back',
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppDimensions.space2),
                const Center(
                  child: ModernAvatar(
                    radius: 34,
                    backgroundColor: AppColors.softMint,
                    child: Icon(
                      Icons.balance,
                      color: AppColors.primaryGreen,
                      size: 34,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.space5),
                const Center(
                  child: Text(
                    'Create Your Account',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.displayMedium,
                  ),
                ),
                const SizedBox(height: AppDimensions.space2),
                Center(
                  child: Text(
                    'Join Pakistan Law Assistant and access legal services',
                    textAlign: TextAlign.center,
                    style: mutedText,
                  ),
                ),
                const SizedBox(height: AppDimensions.space8),
                GlassCard(
                  padding: const EdgeInsets.all(AppDimensions.space6),
                  borderRadius: AppDimensions.radiusXLarge,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('I am a...', style: AppTextStyles.labelLarge),
                      const SizedBox(height: AppDimensions.space2),
                      Row(
                        children: [
                          Expanded(
                            child: _RoleOption(
                              label: 'Customer',
                              selected: !_isLawyer,
                              onTap: () => setState(() => _isLawyer = false),
                            ),
                          ),
                          const SizedBox(width: AppDimensions.space3),
                          Expanded(
                            child: _RoleOption(
                              label: 'Lawyer',
                              selected: _isLawyer,
                              onTap: () => setState(() => _isLawyer = true),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.space6),
                      AppInputField(
                        controller: _nameController,
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        prefixIcon: const Icon(Icons.person_outline),
                        textCapitalization: TextCapitalization.words,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(_nameCharacters),
                        ],
                        validator: (value) => _requiredField(
                          value,
                          'Please enter your full name',
                        ),
                      ),
                      fieldGap,
                      AppInputField(
                        controller: _emailController,
                        label: 'Email Address',
                        hint: 'Enter your email',
                        prefixIcon: const Icon(Icons.email_outlined),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          final email = value?.trim() ?? '';
                          if (email.isEmpty) return 'Please enter your email';
                          if (!_emailPattern.hasMatch(email)) {
                            return 'Please enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      fieldGap,
                      const Text(
                        'Phone Number',
                        style: AppTextStyles.labelLarge,
                      ),
                      const SizedBox(height: AppDimensions.space2),
                      IntlPhoneField(
                        initialCountryCode: 'PK',
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: '3XX XXXXXXX',
                          hintStyle: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textHint,
                          ),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.all(
                            AppDimensions.space4,
                          ),
                          enabledBorder: _phoneBorder(AppColors.borderInput),
                          focusedBorder: _phoneBorder(
                            AppColors.primaryGreen,
                            1.5,
                          ),
                          errorBorder: _phoneBorder(AppColors.error),
                          focusedErrorBorder: _phoneBorder(
                            AppColors.error,
                            1.5,
                          ),
                        ),
                        onChanged: (phone) => _localPhoneNumber = phone.number,
                        onCountryChanged: (country) =>
                            _dialCode = country.dialCode,
                      ),
                      fieldGap,
                      AppInputField(
                        controller: _cityController,
                        label: 'City',
                        hint: 'e.g., Lahore',
                        prefixIcon: const Icon(Icons.location_city_outlined),
                        textCapitalization: TextCapitalization.words,
                        validator: (value) =>
                            _requiredField(value, 'Please enter your city'),
                      ),
                      fieldGap,
                      if (_isLawyer) ...[
                        AppInputField(
                          controller: _licenseController,
                          label: 'Bar Council License Number',
                          hint: 'e.g., PBC-12345',
                          prefixIcon: const Icon(Icons.badge_outlined),
                          validator: (value) => _requiredField(
                            value,
                            'Please provide your license number',
                          ),
                        ),
                        fieldGap,
                        AppInputField(
                          controller: _specializationController,
                          label: 'Specialization',
                          hint: 'e.g., Criminal, Family Law',
                          prefixIcon: const Icon(Icons.gavel_outlined),
                          textCapitalization: TextCapitalization.words,
                          validator: (value) => _requiredField(
                            value,
                            'Please provide your specialization',
                          ),
                        ),
                        fieldGap,
                        AppInputField(
                          controller: _experienceController,
                          label: 'Experience (years)',
                          hint: 'e.g., 10',
                          prefixIcon: const Icon(Icons.work_outline),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            final years = int.tryParse(value?.trim() ?? '');
                            if (years == null || years > 70) {
                              return 'Enter experience in years';
                            }
                            return null;
                          },
                        ),
                        fieldGap,
                        AppInputField(
                          controller: _feeController,
                          label: 'Consultation Fee (PKR)',
                          hint: 'e.g., 5000',
                          prefixIcon: const Icon(Icons.payments_outlined),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            final fee = int.tryParse(value?.trim() ?? '');
                            if (fee == null || fee <= 0) {
                              return 'Enter your consultation fee';
                            }
                            return null;
                          },
                        ),
                        fieldGap,
                        AppInputField(
                          controller: _bioController,
                          label: 'Bio',
                          hint: 'Briefly describe your practice',
                          prefixIcon: const Icon(Icons.description_outlined),
                          maxLines: 3,
                        ),
                        fieldGap,
                        const Text(
                          'Lawyer accounts are verified before appearing in the public directory.',
                          style: AppTextStyles.bodySmall,
                        ),
                        fieldGap,
                      ],
                      AppInputField(
                        controller: _passwordController,
                        label: 'Password',
                        hint: 'At least 8 characters',
                        prefixIcon: const Icon(Icons.lock_outlined),
                        obscureText: _obscurePassword,
                        suffixIcon: _visibilityToggle(
                          _obscurePassword,
                          () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please create a password';
                          }
                          if (value.length < 8 ||
                              !value.contains(RegExp(r'[A-Za-z]')) ||
                              !value.contains(RegExp(r'\d'))) {
                            return 'Use 8+ characters with a letter and a number';
                          }
                          return null;
                        },
                      ),
                      fieldGap,
                      AppInputField(
                        controller: _confirmPasswordController,
                        label: 'Confirm Password',
                        hint: 'Confirm your password',
                        prefixIcon: const Icon(Icons.lock_reset_outlined),
                        obscureText: _obscureConfirmPassword,
                        suffixIcon: _visibilityToggle(
                          _obscureConfirmPassword,
                          () => setState(
                            () => _obscureConfirmPassword =
                                !_obscureConfirmPassword,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppDimensions.space5),
                      Row(
                        children: [
                          Checkbox(
                            value: _acceptedTerms,
                            activeColor: AppColors.primaryGreen,
                            onChanged: (value) =>
                                setState(() => _acceptedTerms = value ?? false),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(
                                () => _acceptedTerms = !_acceptedTerms,
                              ),
                              child: Text(
                                'I agree to the Terms & Privacy Policy',
                                style: mutedText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.space6),
                      AppButton.primary(
                        text: 'Create Account',
                        isLoading: _isLoading,
                        onPressed: _register,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimensions.space7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text('Already have an account?', style: mutedText),
                    ),
                    TextButton(
                      onPressed: () => context.go('/login'),
                      child: const Text('Login', style: AppTextStyles.link),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleOption extends StatelessWidget {
  const _RoleOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.primaryGreen : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
          side: BorderSide(
            color: selected ? AppColors.primaryGreen : AppColors.borderInput,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 56,
            child: Center(
              child: Text(
                label,
                style: AppTextStyles.labelLarge.copyWith(
                  color: selected
                      ? AppColors.textOnPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
