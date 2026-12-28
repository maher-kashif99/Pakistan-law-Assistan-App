import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_input_field.dart';

class HelpSupportScreen extends ConsumerStatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  ConsumerState<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends ConsumerState<HelpSupportScreen> {
  final _searchController = TextEditingController();

  final List<_FAQCategory> _faqCategories = [
    _FAQCategory(
      title: 'Account & Profile',
      icon: Icons.person_outline,
      faqs: [
        _FAQ(
          'How do I create an account?',
          'You can sign up using email/password or Google/Apple. Select your role (Client or Lawyer) during registration.',
        ),
        _FAQ(
          'How do I edit my profile?',
          'Go to Profile → tap Edit icon → update your information → Save.',
        ),
        _FAQ(
          'How do I change my password?',
          'Go to Settings → Change Password → enter current and new password.',
        ),
        _FAQ(
          'How do I delete my account?',
          'Go to Settings → Delete Account → confirm. This action is irreversible.',
        ),
      ],
    ),
    _FAQCategory(
      title: 'Finding & Hiring Lawyers',
      icon: Icons.gavel,
      faqs: [
        _FAQ(
          'How do I find a lawyer?',
          'Use the Lawyers tab to search by name, specialization, city, or use filters for experience, rating, and fee.',
        ),
        _FAQ(
          'What does "Verified" mean?',
          'Verified lawyers have submitted their Bar Council license and been validated by our team.',
        ),
        _FAQ(
          'How do I hire a lawyer?',
          'Visit a lawyer\'s profile → tap "Hire Lawyer" → fill case details → submit request → complete payment.',
        ),
        _FAQ(
          'Can I message a lawyer before hiring?',
          'Yes, use the "Message" button on any lawyer profile to ask questions.',
        ),
      ],
    ),
    _FAQCategory(
      title: 'Appointments & Consultations',
      icon: Icons.calendar_month,
      faqs: [
        _FAQ(
          'How do I book an appointment?',
          'Go to a lawyer\'s profile → tap "Book Appointment" → select date, time, type → confirm → pay.',
        ),
        _FAQ(
          'What consultation types are available?',
          'Office Visit, Phone Call, and Video Call. Availability depends on the lawyer.',
        ),
        _FAQ(
          'Can I reschedule or cancel?',
          'Yes, go to My Appointments → select appointment → Reschedule or Cancel. Cancellation policies apply.',
        ),
        _FAQ(
          'How do I join a video call?',
          'At appointment time, go to My Appointments → tap "Join Call" → grant camera/microphone permissions.',
        ),
      ],
    ),
    _FAQCategory(
      title: 'Cases & Documents',
      icon: Icons.folder_outlined,
      faqs: [
        _FAQ(
          'How do I create a case?',
          'Go to Cases → Create New Case → fill details → assign lawyer (optional) → upload documents → Save.',
        ),
        _FAQ(
          'How do I upload documents?',
          'Open a case → Documents tab → Upload → choose file or scan with camera.',
        ),
        _FAQ(
          'What document types are supported?',
          'PDF, DOCX, JPG, PNG up to 10MB each.',
        ),
        _FAQ(
          'Can I generate legal documents?',
          'Yes, go to Documents → select template → fill form → AI generates document → review and download.',
        ),
      ],
    ),
    _FAQCategory(
      title: 'Payments & Billing',
      icon: Icons.payment,
      faqs: [
        _FAQ(
          'What payment methods are accepted?',
          'Debit/Credit cards, JazzCash, Easypaisa, Bank Transfer.',
        ),
        _FAQ(
          'Is my payment secure?',
          'Yes, all payments are encrypted and processed through secure payment gateways.',
        ),
        _FAQ(
          'How do I get a receipt?',
          'After payment, a receipt is automatically generated. View in My Appointments or Profile → Payment History.',
        ),
        _FAQ(
          'Can I get a refund?',
          'Refunds follow the lawyer\'s cancellation policy. Contact support for disputes.',
        ),
      ],
    ),
    _FAQCategory(
      title: 'Technical Issues',
      icon: Icons.build_outlined,
      faqs: [
        _FAQ(
          'App is crashing or freezing',
          'Try: 1) Restart app 2) Clear cache in Settings 3) Update app 4) Reinstall. Contact support if persists.',
        ),
        _FAQ(
          'Not receiving notifications',
          'Check: 1) App notification permissions 2) Phone battery optimization 3) In-app notification settings.',
        ),
        _FAQ(
          'Video call not working',
          'Ensure: 1) Camera/microphone permissions granted 2) Stable internet 3) Latest app version.',
        ),
        _FAQ(
          'Forgot password',
          'Tap "Forgot Password" on login screen → enter email/phone → receive OTP → reset password.',
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Help & Support', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              cursorColor: AppColors.primaryGreen,
                            controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search help articles...',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textHint,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.primaryGreen,
                ),
                filled: true,
                fillColor: AppColors.cardBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.space4,
                  vertical: AppDimensions.space3,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Contact Support', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            Row(
              children: [
                Expanded(
                  child: _ContactCard(
                    icon: Icons.chat_bubble_outline,
                    title: 'Live Chat',
                    subtitle: 'Chat with support agent',
                    color: AppColors.primaryGreen,
                    onTap: () => context.push('/chat/support'),
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: _ContactCard(
                    icon: Icons.email_outlined,
                    title: 'Legal Disclaimer',
                    subtitle: 'General information, not legal advice',
                    color: AppColors.info,
                    onTap: () => context.push('/profile/disclaimer'),
                  ),
                ),
                const SizedBox(width: AppDimensions.space3),
                Expanded(
                  child: _ContactCard(
                    icon: Icons.phone_outlined,
                    title: 'Emergency',
                    subtitle: 'Police emergency: 15',
                    color: AppColors.success,
                    onTap: () => context.push('/profile/disclaimer'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Report a Problem', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Found a bug or have feedback?',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  AppInputField(
                    label: 'Description',
                    hint: 'Describe the issue...',
                    maxLines: 3,
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  AppInputField(
                    label: 'Screenshot (Optional)',
                    hint: 'Attach screenshot',
                    suffixIcon: const Icon(Icons.attach_file),
                    onSuffixTap: () {},
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  AppButton.primary(
                    text: 'Submit Report',
                    isFullWidth: false,
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Report submitted successfully'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text(
              'Frequently Asked Questions',
              style: AppTextStyles.headlineSmall,
            ),
            const SizedBox(height: AppDimensions.space4),
            ..._faqCategories
                .map((category) => _FAQCategoryWidget(category: category))
                .toList(),
            const SizedBox(height: AppDimensions.space5),

            Text('Legal', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  _LinkTile(
                    icon: Icons.policy_outlined,
                    title: 'Privacy Policy',
                    onTap: () => context.push('/profile/disclaimer'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _LinkTile(
                    icon: Icons.description_outlined,
                    title: 'Terms & Conditions',
                    onTap: () => context.push('/profile/disclaimer'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _LinkTile(
                    icon: Icons.menu_book_outlined,
                    title: 'User Guide',
                    onTap: () => context.push('/profile/disclaimer'),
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
}

class _FAQCategory {
  final String title;
  final IconData icon;
  final List<_FAQ> faqs;

  _FAQCategory({required this.title, required this.icon, required this.faqs});
}

class _FAQ {
  final String question;
  final String answer;

  _FAQ(this.question, this.answer);
}

class _FAQCategoryWidget extends StatelessWidget {
  final _FAQCategory category;

  const _FAQCategoryWidget({required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(category.icon, color: AppColors.primaryGreen, size: 20),
            const SizedBox(width: AppDimensions.space2),
            Text(category.title, style: AppTextStyles.titleMedium),
          ],
        ),
        const SizedBox(height: AppDimensions.space3),
        AppCard(
          padding: EdgeInsets.zero,
          child: ExpansionPanelList.radio(
            children: category.faqs
                .map(
                  (faq) => ExpansionPanelRadio(
                    value: faq.question,
                    headerBuilder: (context, isExpanded) => ListTile(
                      title: Text(
                        faq.question,
                        style: AppTextStyles.bodyMedium,
                      ),
                    ),
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppDimensions.screenPaddingHorizontal,
                        0,
                        AppDimensions.screenPaddingHorizontal,
                        AppDimensions.space4,
                      ),
                      child: Text(
                        faq.answer,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: AppDimensions.space4),
      ],
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: AppCard(
        padding: const EdgeInsets.all(AppDimensions.space4),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: AppDimensions.space3),
            Text(title, style: AppTextStyles.bodyMedium),
            Text(
              subtitle,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _LinkTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.space2),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.primaryGreen,
              size: AppDimensions.iconMedium,
            ),
            const SizedBox(width: AppDimensions.space3),
            Text(title, style: AppTextStyles.bodyMedium),
            const Spacer(),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}
