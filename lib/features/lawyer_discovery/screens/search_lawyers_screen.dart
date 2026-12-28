import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_input_field.dart';

class SearchLawyersScreen extends ConsumerStatefulWidget {
  const SearchLawyersScreen({super.key});

  @override
  ConsumerState<SearchLawyersScreen> createState() =>
      _SearchLawyersScreenState();
}

class _SearchLawyersScreenState extends ConsumerState<SearchLawyersScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'All';
  final Set<String> _quickFilters = {};
  final List<String> _categories = [
    'All',
    'Civil',
    'Criminal',
    'Family',
    'Tax',
    'Corporate',
    'Property',
    'Labour',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    final query = _searchController.text.trim();
    final filters = <String, dynamic>{
      'query': query,
      if (_selectedCategory != 'All') 'specialization': _selectedCategory,
      if (_quickFilters.isNotEmpty) 'quickFilters': _quickFilters.toList(),
      if (_quickFilters.contains('Under PKR 5,000')) 'maxFee': 5000,
      if (_quickFilters.contains('10+ Years Exp.')) 'minExperience': 10,
    };
    context.push('/lawyers/results', extra: filters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Find a Lawyer', style: AppTextStyles.headlineMedium),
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
              onSubmitted: (_) => _performSearch(),
              decoration: InputDecoration(
                hintText: 'Search by name or specialization',
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textHint,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.primaryGreen,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.tune, color: AppColors.primaryGreen),
                  onPressed: () => _showFilterSheet(context),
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
            const SizedBox(height: AppDimensions.space3),
            Container(
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: AppColors.warningLight,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline, color: AppColors.warning, size: 18),
                const SizedBox(width: AppDimensions.space2),
                Expanded(child: Text(
                  'Demo build: lawyer profiles, ratings and fees are sample data until a real backend is connected.',
                  style: AppTextStyles.bodySmall,
                )),
              ]),
            ),
            const SizedBox(height: AppDimensions.space5),
            Text('Browse by Category', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: AppDimensions.space2),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                      selectedColor: AppColors.softMint,
                      checkmarkColor: AppColors.primaryGreen,
                      backgroundColor: AppColors.cardBackground,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryGreen
                            : AppColors.borderLight,
                      ),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.primaryGreen
                            : AppColors.textPrimary,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppDimensions.space5),
            Text('Quick Filters', style: AppTextStyles.titleMedium),
            const SizedBox(height: AppDimensions.space3),
            Wrap(
              spacing: AppDimensions.space2,
              runSpacing: AppDimensions.space2,
              children: [
                _FilterChip(
                  label: 'Verified Only',
                  selected: _quickFilters.contains('Verified Only'),
                  icon: Icons.verified,
                  onTap: () => setState(() => _quickFilters.contains('Verified Only') ? _quickFilters.remove('Verified Only') : _quickFilters.add('Verified Only')),
                ),
                _FilterChip(
                  label: 'Available Today',
                  selected: _quickFilters.contains('Available Today'),
                  icon: Icons.schedule,
                  onTap: () => setState(() => _quickFilters.contains('Available Today') ? _quickFilters.remove('Available Today') : _quickFilters.add('Available Today')),
                ),
                _FilterChip(
                  label: 'Video Consultation',
                  selected: _quickFilters.contains('Video Consultation'),
                  icon: Icons.videocam,
                  onTap: () => setState(() => _quickFilters.contains('Video Consultation') ? _quickFilters.remove('Video Consultation') : _quickFilters.add('Video Consultation')),
                ),
                _FilterChip(
                  label: 'Under PKR 5,000',
                  selected: _quickFilters.contains('Under PKR 5,000'),
                  icon: Icons.attach_money,
                  onTap: () => setState(() => _quickFilters.contains('Under PKR 5,000') ? _quickFilters.remove('Under PKR 5,000') : _quickFilters.add('Under PKR 5,000')),
                ),
                _FilterChip(
                  label: '10+ Years Exp.',
                  selected: _quickFilters.contains('10+ Years Exp.'),
                  icon: Icons.star,
                  onTap: () => setState(() => _quickFilters.contains('10+ Years Exp.') ? _quickFilters.remove('10+ Years Exp.') : _quickFilters.add('10+ Years Exp.')),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Featured Lawyers', style: AppTextStyles.headlineSmall),
                TextButton(
                  onPressed: () => _performSearch(),
                  child: Text('View All', style: AppTextStyles.link),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space3),
            _buildFeaturedLawyers(context),
            const SizedBox(height: AppDimensions.space6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Top Rated', style: AppTextStyles.headlineSmall),
                TextButton(
                  onPressed: () => _performSearch(),
                  child: Text('View All', style: AppTextStyles.link),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space3),
            _buildTopRatedLawyers(context),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedLawyers(BuildContext context) {
    final featuredLawyers = [
      _FeaturedLawyer(
        name: 'Barrister Ahmed Hassan',
        designation: 'Senior Advocate Supreme Court',
        experience: 25,
        rating: 4.9,
        reviewCount: 127,
        fee: 15000,
        specializations: ['Constitutional', 'Civil', 'Corporate'],
        city: 'Islamabad',
        isVerified: true,
      ),
      _FeaturedLawyer(
        name: 'Advocate Sarah Malik',
        designation: 'Family Law Specialist',
        experience: 15,
        rating: 4.8,
        reviewCount: 89,
        fee: 8000,
        specializations: ['Family', 'Divorce', 'Child Custody'],
        city: 'Lahore',
        isVerified: true,
      ),
      _FeaturedLawyer(
        name: 'Barrister Omar Khan',
        designation: 'Criminal Defense Expert',
        experience: 18,
        rating: 4.7,
        reviewCount: 103,
        fee: 12000,
        specializations: ['Criminal', 'Bail', 'White Collar'],
        city: 'Karachi',
        isVerified: true,
      ),
    ];

    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: featuredLawyers.length,
        itemBuilder: (context, index) {
          final lawyer = featuredLawyers[index];
          return Container(
            width: 280,
            margin: EdgeInsets.only(
              right: index == featuredLawyers.length - 1
                  ? 0
                  : AppDimensions.space3,
            ),
            child: _FeaturedLawyerCard(lawyer: lawyer),
          );
        },
      ),
    );
  }

  Widget _buildTopRatedLawyers(BuildContext context) {
    final topRated = [
      _FeaturedLawyer(
        name: 'Advocate Fatima Ali',
        designation: 'Property & Tax Law',
        experience: 12,
        rating: 4.9,
        reviewCount: 76,
        fee: 7000,
        specializations: ['Property', 'Tax', 'Revenue'],
        city: 'Lahore',
        isVerified: true,
      ),
      _FeaturedLawyer(
        name: 'Barrister Hassan Raza',
        designation: 'Corporate & Commercial',
        experience: 14,
        rating: 4.8,
        reviewCount: 65,
        fee: 10000,
        specializations: ['Corporate', 'Commercial', 'M&A'],
        city: 'Karachi',
        isVerified: true,
      ),
    ];

    return Column(
      children: topRated
          .map(
            (lawyer) => Padding(
              padding: const EdgeInsets.only(bottom: AppDimensions.space3),
              child: _LawyerListCard(lawyer: lawyer),
            ),
          )
          .toList(),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXLarge),
        ),
      ),
      builder: (context) => _FilterSheet(
        onApply: (filters) {
          context.push('/lawyers/results', extra: filters);
        },
      ),
    );
  }
}

class _FeaturedLawyer {
  final String name;
  final String designation;
  final int experience;
  final double rating;
  final int reviewCount;
  final int fee;
  final List<String> specializations;
  final String city;
  final bool isVerified;

  _FeaturedLawyer({
    required this.name,
    required this.designation,
    required this.experience,
    required this.rating,
    required this.reviewCount,
    required this.fee,
    required this.specializations,
    required this.city,
    required this.isVerified,
  });
}

class _FeaturedLawyerCard extends StatelessWidget {
  final _FeaturedLawyer lawyer;

  const _FeaturedLawyerCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () =>
          context.push('/lawyers/profile/${lawyer.name.replaceAll(' ', '_')}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.softMint,
                child: Text(
                  lawyer.name.split(' ').map((n) => n[0]).take(2).join(),
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: AppColors.primaryGreen,
                  ),
                ),
              ),
              if (lawyer.isVerified)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.goldAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(
            lawyer.name,
            style: AppTextStyles.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            lawyer.designation,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppDimensions.space2),
          Row(
            children: [
              const Icon(Icons.star, color: AppColors.goldAccent, size: 14),
              const SizedBox(width: 4),
              Text('${lawyer.rating}', style: AppTextStyles.labelSmall),
              Text(' (${lawyer.reviewCount})', style: AppTextStyles.caption),
            ],
          ),
          const SizedBox(height: AppDimensions.space2),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: lawyer.specializations
                .map(
                  (s) => Chip(
                    label: Text(s, style: AppTextStyles.caption),
                    backgroundColor: AppColors.softMint,
                    side: BorderSide.none,
                    labelStyle: AppTextStyles.caption.copyWith(
                      color: AppColors.primaryGreen,
                    ),
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                )
                .toList(),
          ),
          const Spacer(),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 12,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 2),
              Text(lawyer.city, style: AppTextStyles.caption),
              const Spacer(),
              Text(
                'PKR ${lawyer.fee}/hr',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primaryGreen,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LawyerListCard extends StatelessWidget {
  final _FeaturedLawyer lawyer;

  const _LawyerListCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () =>
          context.push('/lawyers/profile/${lawyer.name.replaceAll(' ', '_')}'),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Row(
        children: [
          Stack(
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
              if (lawyer.isVerified)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.goldAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified,
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        lawyer.name,
                        style: AppTextStyles.titleMedium,
                      ),
                    ),
                    if (lawyer.isVerified)
                      const Icon(
                        Icons.verified,
                        color: AppColors.goldAccent,
                        size: 16,
                      ),
                  ],
                ),
                Text(
                  lawyer.designation,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: AppDimensions.space2),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: AppColors.goldAccent,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text('${lawyer.rating}', style: AppTextStyles.labelSmall),
                    Text(
                      ' (${lawyer.reviewCount})',
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(width: AppDimensions.space3),
                    Icon(
                      Icons.work_history,
                      size: 12,
                      color: AppColors.textTertiary,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${lawyer.experience} yrs',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.space2),
                Wrap(
                  spacing: 4,
                  children: lawyer.specializations
                      .map(
                        (s) => Chip(
                          label: Text(s, style: AppTextStyles.caption),
                          backgroundColor: AppColors.softMint,
                          side: BorderSide.none,
                          labelStyle: AppTextStyles.caption.copyWith(
                            color: AppColors.primaryGreen,
                          ),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'PKR ${lawyer.fee}/hr',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.primaryGreen,
                ),
              ),
              const SizedBox(height: AppDimensions.space2),
              AppButton.outline(
                text: 'View Profile',
                isFullWidth: false,
                size: ButtonSize.small,
                onPressed: () => context.push(
                  '/lawyers/profile/${lawyer.name.replaceAll(' ', '_')}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;

  const _FilterChip({
    required this.label,
    required this.icon,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 14, color: AppColors.primaryGreen),
      label: Text(
        label,
        style: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryGreen),
      ),
      backgroundColor: selected ? AppColors.primaryGreen : AppColors.softMint,
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
    );
  }
}

class _FilterSheet extends ConsumerStatefulWidget {
  final Function(Map<String, dynamic>) onApply;

  const _FilterSheet({required this.onApply});

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  final _cityController = TextEditingController();
  final _minExpController = TextEditingController();
  final _maxExpController = TextEditingController();
  final _minFeeController = TextEditingController();
  final _maxFeeController = TextEditingController();
  double _minRating = 0;
  String? _selectedLanguage;
  bool _verifiedOnly = false;
  bool _availableOnly = false;

  @override
  void dispose() {
    _cityController.dispose();
    _minExpController.dispose();
    _maxExpController.dispose();
    _minFeeController.dispose();
    _maxFeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) => Container(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: AppDimensions.space4),
                decoration: BoxDecoration(
                  color: AppColors.textTertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Filters', style: AppTextStyles.headlineSmall),
                TextButton(
                  onPressed: () => _resetFilters(),
                  child: Text('Reset', style: AppTextStyles.link),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space4),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Location'),
                    AppInputField(
                      label: 'City',
                      hint: 'e.g., Lahore, Karachi, Islamabad',
                      controller: _cityController,
                      prefixIcon: const Icon(Icons.location_city),
                    ),
                    const SizedBox(height: AppDimensions.space4),
                    _buildSectionTitle('Experience'),
                    Row(
                      children: [
                        Expanded(
                          child: AppInputField(
                            label: 'Min Years',
                            hint: '0',
                            controller: _minExpController,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: AppDimensions.space3),
                        Expanded(
                          child: AppInputField(
                            label: 'Max Years',
                            hint: '50',
                            controller: _maxExpController,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.space4),
                    _buildSectionTitle('Consultation Fee (PKR)'),
                    Row(
                      children: [
                        Expanded(
                          child: AppInputField(
                            label: 'Min Fee',
                            hint: '0',
                            controller: _minFeeController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.currency_rupee),
                          ),
                        ),
                        const SizedBox(width: AppDimensions.space3),
                        Expanded(
                          child: AppInputField(
                            label: 'Max Fee',
                            hint: '50000',
                            controller: _maxFeeController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(Icons.currency_rupee),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.space4),
                    _buildSectionTitle('Minimum Rating'),
                    Slider(
                      value: _minRating,
                      min: 0,
                      max: 5,
                      divisions: 10,
                      label: _minRating == 0
                          ? 'Any'
                          : '${_minRating.toStringAsFixed(1)}+',
                      onChanged: (value) => setState(() => _minRating = value),
                      activeColor: AppColors.primaryGreen,
                    ),
                    Text(
                      _minRating == 0
                          ? 'Any rating'
                          : '${_minRating.toStringAsFixed(1)} stars and above',
                      style: AppTextStyles.bodySmall,
                    ),
                    const SizedBox(height: AppDimensions.space4),
                    _buildSectionTitle('Language'),
                    DropdownButtonFormField<String>(
                      value: _selectedLanguage,
                      decoration: InputDecoration(
                        hintText: 'Any Language',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMedium,
                          ),
                          borderSide: const BorderSide(
                            color: AppColors.borderLight,
                          ),
                        ),
                        filled: true,
                        fillColor: AppColors.cardBackground,
                      ),
                      items:
                          [
                                'English',
                                'Urdu',
                                'Punjabi',
                                'Sindhi',
                                'Pashto',
                                'Balochi',
                              ]
                              .map(
                                (lang) => DropdownMenuItem(
                                  value: lang,
                                  child: Text(lang),
                                ),
                              )
                              .toList(),
                      onChanged: (value) =>
                          setState(() => _selectedLanguage = value),
                    ),
                    const SizedBox(height: AppDimensions.space4),
                    _buildSectionTitle('Options'),
                    CheckboxListTile(
                      title: Text(
                        'Verified Lawyers Only',
                        style: AppTextStyles.bodyMedium,
                      ),
                      value: _verifiedOnly,
                      onChanged: (value) =>
                          setState(() => _verifiedOnly = value ?? false),
                      activeColor: AppColors.primaryGreen,
                      contentPadding: EdgeInsets.zero,
                    ),
                    CheckboxListTile(
                      title: Text(
                        'Available for Consultation Today',
                        style: AppTextStyles.bodyMedium,
                      ),
                      value: _availableOnly,
                      onChanged: (value) =>
                          setState(() => _availableOnly = value ?? false),
                      activeColor: AppColors.primaryGreen,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.space4),
            Row(
              children: [
                Expanded(
                  child: AppButton.outline(
                    text: 'Cancel',
                    onPressed: () => context.pop(),
                  ),
                ),
                const SizedBox(width: AppDimensions.space4),
                Expanded(
                  child: AppButton.primary(
                    text: 'Apply Filters',
                    onPressed: () => _applyFilters(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space2),
      child: Text(title, style: AppTextStyles.titleMedium),
    );
  }

  void _resetFilters() {
    setState(() {
      _cityController.clear();
      _minExpController.clear();
      _maxExpController.clear();
      _minFeeController.clear();
      _maxFeeController.clear();
      _minRating = 0;
      _selectedLanguage = null;
      _verifiedOnly = false;
      _availableOnly = false;
    });
  }

  void _applyFilters() {
    final filters = <String, dynamic>{};
    if (_cityController.text.isNotEmpty)
      filters['city'] = _cityController.text.trim();
    if (_minExpController.text.isNotEmpty)
      filters['minExperience'] = int.tryParse(_minExpController.text);
    if (_maxExpController.text.isNotEmpty)
      filters['maxExperience'] = int.tryParse(_maxExpController.text);
    if (_minFeeController.text.isNotEmpty)
      filters['minFee'] = double.tryParse(_minFeeController.text);
    if (_maxFeeController.text.isNotEmpty)
      filters['maxFee'] = double.tryParse(_maxFeeController.text);
    if (_minRating > 0) filters['minRating'] = _minRating;
    if (_selectedLanguage != null) filters['languages'] = [_selectedLanguage];
    if (_verifiedOnly) filters['isVerified'] = true;
    if (_availableOnly) filters['isAvailable'] = true;
    widget.onApply(filters);
    context.pop();
  }
}
