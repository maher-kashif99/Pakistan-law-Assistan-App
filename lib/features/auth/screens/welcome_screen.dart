import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/glass_card.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: AppColors.welcomeGradient),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: constraints.maxWidth,
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(
                      AppDimensions.screenPaddingHorizontal,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const FadeSlideIn(child: _Brand()),
                        const SizedBox(height: AppDimensions.space8),
                        FadeSlideIn(
                          order: 2,
                          child: _StartCard(
                            onStart: () => context.go('/login'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: 0.12),
            border: Border.all(color: AppColors.goldAccentLight, width: 1.5),
          ),
          child: const Icon(
            Icons.balance_rounded,
            color: AppColors.goldAccentLight,
            size: 48,
          ),
        ),
        const SizedBox(height: AppDimensions.space6),
        Text(
          'Pakistan Law Assistant',
          textAlign: TextAlign.center,
          style: AppTextStyles.brandTitleWhite.copyWith(fontSize: 30),
        ),
        const SizedBox(height: AppDimensions.space2),
        Text(
          'Your AI Legal Companion',
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineSmall.copyWith(
            color: AppColors.goldAccentLight,
          ),
        ),
      ],
    );
  }
}

class _StartCard extends StatelessWidget {
  const _StartCard({required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.space6),
      borderRadius: AppDimensions.radiusXLarge,
      hasGradient: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Welcome',
            style: AppTextStyles.headlineLarge.copyWith(
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(height: AppDimensions.space5),
          const _Feature(
            icon: Icons.auto_awesome_rounded,
            text: 'Get AI-powered legal guidance',
          ),
          const _Feature(
            icon: Icons.person_search_rounded,
            text: 'Find trusted lawyers',
          ),
          const _Feature(
            icon: Icons.folder_shared_rounded,
            text: 'Manage your cases in one place',
          ),
          const SizedBox(height: AppDimensions.space3),
          SizedBox(
            height: AppDimensions.buttonHeightLarge,
            child: ElevatedButton(
              onPressed: onStart,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                foregroundColor: AppColors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusLarge,
                  ),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Get Started', style: AppTextStyles.buttonLarge),
                  SizedBox(width: AppDimensions.space3),
                  Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppDimensions.space4),
          const Text(
            'AI guidance is not a substitute for advice from a qualified lawyer.',
            textAlign: TextAlign.center,
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space2),
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(icon, size: 22, color: AppColors.primaryGreen),
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(child: Text(text, style: AppTextStyles.bodyMedium)),
        ],
      ),
    );
  }
}
