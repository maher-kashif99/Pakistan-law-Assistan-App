import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';

class OTPVerificationScreen extends ConsumerStatefulWidget {
  final String contact;
  final bool isRegistration;

  const OTPVerificationScreen({
    super.key,
    required this.contact,
    required this.isRegistration,
  });

  @override
  ConsumerState<OTPVerificationScreen> createState() =>
      _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends ConsumerState<OTPVerificationScreen> {
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  int _resendTimer = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  void _startResendTimer() {
    _resendTimer = 60;
    _canResend = false;
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        _resendTimer--;
        if (_resendTimer <= 0) {
          _canResend = true;
        }
      });
      return _resendTimer > 0;
    });
  }

  Future<void> _verifyOTP() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate OTP verification
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      if (widget.isRegistration) {
        context.go('/profile-setup');
      } else {
        context.go('/reset-password');
      }
    }
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _resendCode() async {
    if (!_canResend) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Code resent successfully')));
      _startResendTimer();
    }
    if (mounted) setState(() => _isLoading = false);
  }

  String _maskContact(String contact) {
    if (contact.contains('@')) {
      final parts = contact.split('@');
      final name = parts[0];
      if (name.length <= 3) return '***@${parts[1]}';
      return '${name.substring(0, 2)}***@${parts[1]}';
    }
    if (contact.length >= 4) {
      return '****${contact.substring(contact.length - 4)}';
    }
    return '****';
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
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
                  onPressed: () => context.pop(),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: AppColors.softMint,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.verified_user,
                      color: AppColors.primaryGreen,
                      size: 40,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    'Verify Your Identity',
                    style: AppTextStyles.displayMedium,
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    'We sent a 6-digit code to ${_maskContact(widget.contact)}',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                PinCodeTextField(
                  textStyle: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 20),
                                    appContext: context,
                  length: 6,
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  enableActiveFill: true,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                    fieldHeight: 56,
                    fieldWidth: 48,
                    activeFillColor: AppColors.cardBackground,
                    inactiveFillColor: AppColors.surfaceVariant,
                    selectedFillColor: AppColors.softMint,
                    activeColor: AppColors.primaryGreen,
                    inactiveColor: AppColors.borderLight,
                    selectedColor: AppColors.primaryGreen,
                    borderWidth: 1.5,
                  ),
                  animationDuration: AppDimensions.animationFast,
                  onChanged: (value) {},
                  onCompleted: (value) => _verifyOTP(),
                  validator: (value) {
                    if (value == null || value.length != 6) {
                      return 'Enter 6-digit code';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _canResend ? '' : 'Resend code in $_resendTimer s',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    if (_canResend) ...[
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: _resendCode,
                        child: Text('Resend Code', style: AppTextStyles.link),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 24),
                AppButton.primary(
                  text: 'Verify',
                  isLoading: _isLoading,
                  onPressed: _verifyOTP,
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Wrong or expired code? Request a new one.',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
