import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_chip.dart';
import '../../../models/case.dart';

/// A popular topic chip and the question it sends to the AI assistant.
class _PopularTopic {
  const _PopularTopic(this.label, this.query);

  final String label;
  final String query;
}

class LegalCategoriesScreen extends StatefulWidget {
  const LegalCategoriesScreen({super.key});

  @override
  State<LegalCategoriesScreen> createState() => _LegalCategoriesScreenState();
}

class _LegalCategoriesScreenState extends State<LegalCategoriesScreen> {
  static const List<LegalCategory> _categories = [
    LegalCategory(
      id: 'criminal',
      title: 'Criminal Law',
      description: 'FIR, bail, arrest rights, criminal offenses',
      icon: Icons.shield_outlined,
      color: AppColors.error,
      caseType: CaseType.criminal,
    ),
    LegalCategory(
      id: 'civil',
      title: 'Civil Law',
      description: 'Contracts, property disputes, recovery suits',
      icon: Icons.gavel_outlined,
      color: AppColors.primaryGreen,
      caseType: CaseType.civil,
    ),
    LegalCategory(
      id: 'family',
      title: 'Family Law',
      description: 'Divorce, khula, custody, maintenance, adoption',
      icon: Icons.family_restroom_outlined,
      color: AppColors.info,
      caseType: CaseType.family,
    ),
    LegalCategory(
      id: 'property',
      title: 'Property Law',
      description: 'Inheritance, sale/gift deeds, mutation, wills',
      icon: Icons.home_outlined,
      color: AppColors.warning,
      caseType: CaseType.property,
    ),
    LegalCategory(
      id: 'tax',
      title: 'Tax Law',
      description: 'Income tax, sales tax, appeals, wealth tax',
      icon: Icons.receipt_outlined,
      color: AppColors.goldAccent,
      caseType: CaseType.tax,
    ),
    LegalCategory(
      id: 'corporate',
      title: 'Corporate Law',
      description: 'Company registration, compliance, contracts',
      icon: Icons.business_outlined,
      color: AppColors.success,
      caseType: CaseType.corporate,
    ),
    LegalCategory(
      id: 'labour',
      title: 'Labour Law',
      description: 'Employment disputes, wages, termination, EOBI',
      icon: Icons.work_outline,
      color: Color(0xFF7C3AED),
      caseType: CaseType.labour,
    ),
    LegalCategory(
      id: 'constitutional',
      title: 'Constitutional Law',
      description: 'Writ petitions, fundamental rights, judicial review',
      icon: Icons.balance_outlined,
      color: Color(0xFF64748B),
      caseType: CaseType.constitutional,
    ),
    LegalCategory(
      id: 'cyber_crime',
      title: 'Cyber Crime',
      description: 'Online fraud, harassment, data protection, PECA',
      icon: Icons.computer_outlined,
      color: Color(0xFFEC4899),
      caseType: CaseType.cyberCrime,
    ),
  ];

  static const List<_PopularTopic> _popularTopics = [
    _PopularTopic(
      'Divorce & Khula',
      'Explain how divorce and khula work in Pakistan.',
    ),
    _PopularTopic(
      'Property Inheritance',
      'Explain property inheritance rights in Pakistan.',
    ),
    _PopularTopic('Bail Procedure', 'Explain the bail procedure in Pakistan.'),
    _PopularTopic(
      'Company Registration',
      'What are the steps to register a company in Pakistan?',
    ),
    _PopularTopic(
      'Tax Filing',
      'How do I file an income tax return in Pakistan?',
    ),
    _PopularTopic('Child Custody', 'Explain child custody rules in Pakistan.'),
    _PopularTopic('FIR Process', 'How do I register an FIR in Pakistan?'),
    _PopularTopic('Will Writing', 'How can I make a valid will in Pakistan?'),
  ];

  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LegalCategory> get _filteredCategories {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return _categories;
    return _categories
        .where(
          (c) =>
              c.title.toLowerCase().contains(q) ||
              c.description.toLowerCase().contains(q),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final categories = _filteredCategories;
    // Card height follows the user's text size so content never overflows.
    final textScale = MediaQuery.textScalerOf(
      context,
    ).scale(1.0).clamp(1.0, 1.4).toDouble();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Legal Categories', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(
                AppDimensions.screenPaddingHorizontal,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Search legal topics...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.close),
                              tooltip: 'Clear search',
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                            ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space4),
                  Text('Popular Topics', style: AppTextStyles.titleMedium),
                  const SizedBox(height: AppDimensions.space3),
                  // No fixed height, so chips scale with the text size.
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _popularTopics
                          .map(
                            (topic) => Padding(
                              padding: const EdgeInsets.only(
                                right: AppDimensions.space2,
                              ),
                              child: AppChip.action(
                                label: topic.label,
                                onTap: () => context.push(
                                  '/dashboard/ai-assistant',
                                  extra: {'query': topic.query},
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space5),
                ],
              ),
            ),
          ),
          if (categories.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.space6),
                child: Column(
                  children: [
                    const Icon(
                      Icons.search_off,
                      size: 48,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(height: AppDimensions.space3),
                    Text(
                      'No topics match "${_query.trim()}"',
                      style: AppTextStyles.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.space1),
                    Text(
                      'Try a different word, or ask the AI assistant.',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingHorizontal,
              ),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppDimensions.space3,
                  mainAxisSpacing: AppDimensions.space3,
                  mainAxisExtent: 212 * textScale,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) =>
                      _CategoryCard(category: categories[index]),
                  childCount: categories.length,
                ),
              ),
            ),
          const SliverToBoxAdapter(
            child: SizedBox(height: AppDimensions.space6),
          ),
        ],
      ),
    );
  }
}

class LegalCategory {
  const LegalCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.caseType,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final CaseType caseType;
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category});

  final LegalCategory category;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => _showCategoryOptions(context),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.space3),
            decoration: BoxDecoration(
              color: category.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
            child: Icon(
              category.icon,
              color: category.color,
              size: AppDimensions.iconXLarge,
            ),
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(
            category.title,
            style: AppTextStyles.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppDimensions.space1),
          Text(
            category.description,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          // A plain text label keeps good contrast for every category color
          // (white text on amber or pink badges was hard to read).
          Row(
            children: [
              Text(
                'Explore',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primaryGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textTertiary,
                size: AppDimensions.iconMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCategoryOptions(BuildContext context) {
    // The drag handle and rounded shape come from the app bottom sheet theme.
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => _CategoryOptionsSheet(category: category),
    );
  }
}

class _CategoryOptionsSheet extends StatelessWidget {
  const _CategoryOptionsSheet({required this.category});

  final LegalCategory category;

  /// Closes the sheet, then navigates. The router is captured first because
  /// the sheet context is no longer valid after it closes. The sheet is closed
  /// with Navigator so the correct route is popped.
  void _open(BuildContext context, String route, {Object? extra}) {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.push(route, extra: extra);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.space3),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                ),
                child: Icon(
                  category.icon,
                  color: category.color,
                  size: AppDimensions.iconXLarge,
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(category.title, style: AppTextStyles.headlineSmall),
                    Text(
                      category.description,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space5),
          _OptionTile(
            icon: Icons.smart_toy,
            title: 'Ask AI Assistant',
            subtitle: 'Get instant legal guidance',
            color: AppColors.primaryGreen,
            onTap: () => _open(
              context,
              '/dashboard/ai-assistant',
              extra: {
                'query':
                    'Give me a short overview of ${category.title} in Pakistan '
                    'and the common problems people face.',
              },
            ),
          ),
          _OptionTile(
            icon: Icons.gavel,
            title: 'Find Specialist Lawyers',
            subtitle: 'Browse advocates for this area',
            color: AppColors.info,
            onTap: () => _open(
              context,
              '/lawyers/results',
              extra: {'specialization': category.title},
            ),
          ),
          _OptionTile(
            icon: Icons.menu_book,
            title: 'Browse Legal Guides',
            subtitle: 'Laws, rights and procedures',
            color: AppColors.warning,
            onTap: () => _open(
              context,
              '/dashboard/legal-search',
              extra: {'query': category.title},
            ),
          ),
          _OptionTile(
            icon: Icons.description,
            title: 'Generate Legal Document',
            subtitle: 'Create documents for this area',
            color: AppColors.success,
            onTap: () => _open(context, '/documents/type-selection'),
          ),
          const SizedBox(height: AppDimensions.space4),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.space3),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.space2),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Icon(icon, color: color, size: AppDimensions.iconMedium),
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}
