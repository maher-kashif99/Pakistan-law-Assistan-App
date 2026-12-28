import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

/// Legal disclaimer shown from Settings / Help and linked from AI answers.
class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Legal Disclaimer', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.balance_outlined,
                      color: AppColors.primaryGreen, size: 40),
                  const SizedBox(height: AppDimensions.space4),
                  Text('General information only',
                      style: AppTextStyles.titleMedium),
                  const SizedBox(height: AppDimensions.space3),
                  Text(
                    'Pakistan Law Assistant provides general legal information '
                    'about the laws of Pakistan for educational purposes. It is '
                    'not a law firm, does not create a lawyer-client '
                    'relationship, and is not a substitute for advice from a '
                    'qualified advocate enrolled with a Bar Council.\n\n'
                    'AI answers and document analysis may be incomplete or '
                    'outdated. Laws, court procedures, fees and deadlines '
                    'change, and the right course of action depends on the '
                    'facts of your case. Always verify important information '
                    'and consult a qualified Pakistani lawyer before filing, '
                    'signing, or paying anything.\n\n'
                    'Lawyer profiles, fees and ratings shown in this demo '
                    'build are sample data unless a real backend is connected. '
                    'In an emergency, contact your local police station or '
                    'call 15.',
                    style: AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),
            AppButton.primary(
              text: 'Find a Lawyer',
              onPressed: () => context.push('/lawyers'),
              leadingIcon: const Icon(Icons.gavel_outlined),
            ),
            const SizedBox(height: AppDimensions.space3),
            AppButton.outline(
              text: 'Ask the AI Assistant',
              onPressed: () => context.push('/dashboard/ai-assistant'),
              leadingIcon: const Icon(Icons.smart_toy_outlined),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalTopic {
  const _LegalTopic(this.title, this.category, this.summary, this.icon);
  final String title;
  final String category;
  final String summary;
  final IconData icon;
}

/// Searchable index of common Pakistani legal topics. Summaries are general
/// information; detailed answers come from the AI assistant / a lawyer.
class LegalSearchScreen extends StatefulWidget {
  const LegalSearchScreen({super.key});

  @override
  State<LegalSearchScreen> createState() => _LegalSearchScreenState();
}

class _LegalSearchScreenState extends State<LegalSearchScreen> {
  String _query = '';

  static const _topics = <_LegalTopic>[
    _LegalTopic('Registering an FIR', 'Criminal Law',
        'How a First Information Report is recorded at a police station, what to include, and how to get a copy.', Icons.shield_outlined),
    _LegalTopic('Bail — pre-arrest and post-arrest', 'Criminal Law',
        'The main kinds of bail, which court hears them, and what documents are usually needed.', Icons.lock_open_outlined),
    _LegalTopic('Arrest rights', 'Criminal Law',
        'Rights on arrest, including being produced before a magistrate and access to a lawyer.', Icons.gavel_outlined),
    _LegalTopic('Khula and divorce', 'Family Law',
        'Khula through the Family Court, talaq notice to the Union Council, reconciliation period and effectiveness certificate.', Icons.family_restroom_outlined),
    _LegalTopic('Child custody and maintenance', 'Family Law',
        'Custody is decided on the welfare of the child; maintenance for spouse and children through the Family Court.', Icons.child_care_outlined),
    _LegalTopic('Inheritance shares', 'Property Law',
        'How inheritance is divided under Muslim personal law and how mutation (intiqal) is recorded.', Icons.home_outlined),
    _LegalTopic('Sale deed, gift deed and registry', 'Property Law',
        'Transferring property by sale or gift (hiba), stamp duty, registration and verification of title.', Icons.description_outlined),
    _LegalTopic('Rent agreements and eviction', 'Civil Law',
        'Written rent agreements, security deposits, notice periods and rent controller proceedings.', Icons.apartment_outlined),
    _LegalTopic('Cheque dishonour', 'Criminal Law',
        'What happens when a cheque bounces, legal notice, and criminal/civil remedies.', Icons.receipt_long_outlined),
    _LegalTopic('Consumer complaints', 'Civil Law',
        'Complaining about defective goods or services through consumer courts and authorities.', Icons.shopping_bag_outlined),
    _LegalTopic('Employment and termination', 'Labour Law',
        'Appointment letters, notice period, unpaid wages, EOBI and labour court remedies.', Icons.work_outline),
    _LegalTopic('Fundamental rights', 'Constitutional Law',
        'Rights guaranteed by the Constitution of Pakistan and writ petitions before the High Court.', Icons.balance_outlined),
    _LegalTopic('Online fraud and harassment (PECA)', 'Cyber Crime',
        'Reporting cyber crime to the FIA, preserving evidence, and offences under PECA.', Icons.computer_outlined),
    _LegalTopic('CNIC, domicile and documents', 'Citizen Services',
        'Where to apply for identity and civil documents and how to correct records.', Icons.badge_outlined),
    _LegalTopic('Legal notice', 'Civil Law',
        'What a legal notice is, when to send one, and what it should contain. Templates are in Legal Documents.', Icons.mail_outline),
  ];

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = _topics
        .where((t) =>
            q.isEmpty ||
            t.title.toLowerCase().contains(q) ||
            t.category.toLowerCase().contains(q) ||
            t.summary.toLowerCase().contains(q))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Legal Search', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
            child: TextField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
              cursorColor: AppColors.primaryGreen,
                            onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search FIR, khula, bail, inheritance...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.cardBackground,
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusMedium),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppDimensions.space6),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.search_off_outlined,
                              size: 56, color: AppColors.textTertiary),
                          const SizedBox(height: AppDimensions.space4),
                          Text('No topic matches "$_query"',
                              style: AppTextStyles.titleMedium),
                          const SizedBox(height: AppDimensions.space2),
                          Text(
                            'Try another keyword, or ask the AI assistant directly.',
                            style: AppTextStyles.bodySmall
                                .copyWith(color: AppColors.textTertiary),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          AppButton.primary(
                            text: 'Ask AI Assistant',
                            isFullWidth: false,
                            onPressed: () =>
                                context.push('/dashboard/ai-assistant'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.screenPaddingHorizontal),
                    itemCount: results.length + 1,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppDimensions.space3),
                    itemBuilder: (context, i) {
                      if (i == results.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: AppDimensions.space4),
                          child: Text(
                            'General legal information only — not legal advice. '
                            'See the Legal Disclaimer in Settings.',
                            style: AppTextStyles.caption
                                .copyWith(color: AppColors.textTertiary),
                            textAlign: TextAlign.center,
                          ),
                        );
                      }
                      final t = results[i];
                      return AppCard(
                        padding: const EdgeInsets.all(AppDimensions.space4),
                        onTap: () => context.push('/dashboard/ai-assistant'),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding:
                                  const EdgeInsets.all(AppDimensions.space3),
                              decoration: BoxDecoration(
                                color: AppColors.softMint,
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radiusMedium),
                              ),
                              child: Icon(t.icon,
                                  color: AppColors.primaryGreen, size: 24),
                            ),
                            const SizedBox(width: AppDimensions.space4),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(t.title,
                                      style: AppTextStyles.titleMedium),
                                  Text(t.category,
                                      style: AppTextStyles.caption.copyWith(
                                          color: AppColors.primaryGreen)),
                                  const SizedBox(height: 4),
                                  Text(t.summary,
                                      style: AppTextStyles.bodySmall.copyWith(
                                          color: AppColors.textSecondary)),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right,
                                color: AppColors.textTertiary),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
