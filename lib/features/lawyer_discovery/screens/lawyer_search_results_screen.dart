import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';


class LawyerSearchResultsScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? filters;

  const LawyerSearchResultsScreen({super.key, this.filters});

  @override
  ConsumerState<LawyerSearchResultsScreen> createState() => _LawyerSearchResultsScreenState();
}

class _LawyerSearchResultsScreenState extends ConsumerState<LawyerSearchResultsScreen> {
  String _sortBy = 'rating';
  bool _sortAscending = false;
  bool _isGridView = false;

  final List<_LawyerResult> _lawyers = [
    _LawyerResult(
      id: '1',
      name: 'Barrister Ahmed Hassan',
      designation: 'Senior Advocate Supreme Court',
      experience: 25,
      rating: 4.9,
      reviewCount: 127,
      fee: 15000,
      specializations: ['Constitutional', 'Civil', 'Corporate'],
      city: 'Islamabad',
      isVerified: true,
      isAvailable: true,
    ),
    _LawyerResult(
      id: '2',
      name: 'Advocate Sarah Malik',
      designation: 'Family Law Specialist',
      experience: 15,
      rating: 4.8,
      reviewCount: 89,
      fee: 8000,
      specializations: ['Family', 'Divorce', 'Child Custody'],
      city: 'Lahore',
      isVerified: true,
      isAvailable: true,
    ),
    _LawyerResult(
      id: '3',
      name: 'Barrister Omar Khan',
      designation: 'Criminal Defense Expert',
      experience: 18,
      rating: 4.7,
      reviewCount: 103,
      fee: 12000,
      specializations: ['Criminal', 'Bail', 'White Collar'],
      city: 'Karachi',
      isVerified: true,
      isAvailable: false,
    ),
    _LawyerResult(
      id: '4',
      name: 'Advocate Fatima Ali',
      designation: 'Property & Tax Law',
      experience: 12,
      rating: 4.9,
      reviewCount: 76,
      fee: 7000,
      specializations: ['Property', 'Tax', 'Revenue'],
      city: 'Lahore',
      isVerified: true,
      isAvailable: true,
    ),
    _LawyerResult(
      id: '5',
      name: 'Barrister Hassan Raza',
      designation: 'Corporate & Commercial',
      experience: 14,
      rating: 4.8,
      reviewCount: 65,
      fee: 10000,
      specializations: ['Corporate', 'Commercial', 'M&A'],
      city: 'Karachi',
      isVerified: true,
      isAvailable: true,
    ),
    _LawyerResult(
      id: '6',
      name: 'Advocate Usman Ghani',
      designation: 'Civil Litigation',
      experience: 10,
      rating: 4.6,
      reviewCount: 42,
      fee: 5000,
      specializations: ['Civil', 'Property', 'Contracts'],
      city: 'Rawalpindi',
      isVerified: false,
      isAvailable: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredLawyers = _applyFiltersAndSort(_lawyers);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Search Results (${filteredLawyers.length})', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => setState(() => _isGridView = !_isGridView),
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            tooltip: _isGridView ? 'List View' : 'Grid View',
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                if (value == 'rating_asc') {
                  _sortBy = 'rating';
                  _sortAscending = true;
                } else if (value == 'rating_desc') {
                  _sortBy = 'rating';
                  _sortAscending = false;
                } else if (value == 'fee_asc') {
                  _sortBy = 'fee';
                  _sortAscending = true;
                } else if (value == 'fee_desc') {
                  _sortBy = 'fee';
                  _sortAscending = false;
                } else if (value == 'exp_asc') {
                  _sortBy = 'experience';
                  _sortAscending = true;
                } else if (value == 'exp_desc') {
                  _sortBy = 'experience';
                  _sortAscending = false;
                }
              });
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'rating_desc', child: Text('Rating: High to Low')),
              const PopupMenuItem(value: 'rating_asc', child: Text('Rating: Low to High')),
              const PopupMenuItem(value: 'fee_asc', child: Text('Fee: Low to High')),
              const PopupMenuItem(value: 'fee_desc', child: Text('Fee: High to Low')),
              const PopupMenuItem(value: 'exp_desc', child: Text('Experience: High to Low')),
              const PopupMenuItem(value: 'exp_asc', child: Text('Experience: Low to High')),
            ],
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
          ),
        ],
      ),
      body: filteredLawyers.isEmpty
          ? _buildEmptyState()
          : _isGridView
              ? _buildGridView(filteredLawyers)
              : _buildListView(filteredLawyers),
    );
  }

  List<_LawyerResult> _applyFiltersAndSort(List<_LawyerResult> lawyers) {
    var result = List<_LawyerResult>.from(lawyers);

    if (widget.filters != null) {
      final filters = widget.filters!;
      
      if (filters['query'] != null && filters['query'].toString().isNotEmpty) {
        final query = filters['query'].toString().toLowerCase();
        result = result.where((l) => 
          l.name.toLowerCase().contains(query) ||
          l.specializations.any((s) => s.toLowerCase().contains(query))
        ).toList();
      }
      if (filters['city'] != null) {
        result = result.where((l) => l.city.toLowerCase() == filters['city'].toString().toLowerCase()).toList();
      }
      if (filters['specialization'] != null) {
        result = result.where((l) => l.specializations.any((s) => s.toLowerCase() == filters['specialization'].toString().toLowerCase())).toList();
      }
      if (filters['minExperience'] != null) {
        result = result.where((l) => l.experience >= (filters['minExperience'] as int)).toList();
      }
      if (filters['minRating'] != null) {
        result = result.where((l) => l.rating >= (filters['minRating'] as double)).toList();
      }
      if (filters['minFee'] != null) {
        result = result.where((l) => l.fee >= (filters['minFee'] as double)).toList();
      }
      if (filters['maxFee'] != null) {
        result = result.where((l) => l.fee <= (filters['maxFee'] as double)).toList();
      }
      if (filters['isVerified'] == true) {
        result = result.where((l) => l.isVerified).toList();
      }
      if (filters['isAvailable'] == true) {
        result = result.where((l) => l.isAvailable).toList();
      }
    }

    result.sort((a, b) {
      int comparison;
      switch (_sortBy) {
        case 'rating':
          comparison = a.rating.compareTo(b.rating);
          break;
        case 'fee':
          comparison = a.fee.compareTo(b.fee);
          break;
        case 'experience':
          comparison = a.experience.compareTo(b.experience);
          break;
        default:
          comparison = b.rating.compareTo(a.rating);
      }
      return _sortAscending ? comparison : -comparison;
    });

    return result;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDimensions.space6),
              decoration: BoxDecoration(
                color: AppColors.softMint,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXLarge),
              ),
              child: Icon(Icons.search_off, size: 64, color: AppColors.primaryGreen),
            ),
            const SizedBox(height: AppDimensions.space4),
            Text('No Lawyers Found', style: AppTextStyles.headlineMedium),
            const SizedBox(height: AppDimensions.space2),
            Text(
              'Try adjusting your filters or search terms',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textTertiary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space4),
            AppButton.primary(
              text: 'Clear Filters',
              isFullWidth: false,
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListView(List<_LawyerResult> lawyers) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      itemCount: lawyers.length,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: index == lawyers.length - 1 ? 0 : AppDimensions.space3),
        child: _LawyerResultCard(lawyer: lawyers[index]),
      ),
    );
  }

  Widget _buildGridView(List<_LawyerResult> lawyers) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppDimensions.space3,
        mainAxisSpacing: AppDimensions.space3,
        childAspectRatio: 0.8,
      ),
      itemCount: lawyers.length,
      itemBuilder: (context, index) => _LawyerGridCard(lawyer: lawyers[index]),
    );
  }
}

class _LawyerResult {
  final String id;
  final String name;
  final String designation;
  final int experience;
  final double rating;
  final int reviewCount;
  final int fee;
  final List<String> specializations;
  final String city;
  final bool isVerified;
  final bool isAvailable;

  _LawyerResult({
    required this.id,
    required this.name,
    required this.designation,
    required this.experience,
    required this.rating,
    required this.reviewCount,
    required this.fee,
    required this.specializations,
    required this.city,
    required this.isVerified,
    required this.isAvailable,
  });
}

class _LawyerResultCard extends StatelessWidget {
  final _LawyerResult lawyer;

  const _LawyerResultCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/lawyers/profile/${lawyer.id}'),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.softMint,
                child: Text(
                  lawyer.name.split(' ').map((n) => n[0]).take(2).join(),
                  style: AppTextStyles.titleMedium.copyWith(color: AppColors.primaryGreen),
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
                    child: const Icon(Icons.verified, color: Colors.white, size: 12),
                  ),
                ),
              if (!lawyer.isAvailable)
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.textTertiary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.schedule, color: Colors.white, size: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppDimensions.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(lawyer.name, style: AppTextStyles.titleMedium)),
                    if (lawyer.isVerified) ...[
                      const Icon(Icons.verified, color: AppColors.goldAccent, size: 16),
                      const SizedBox(width: 4),
                      Text('Verified', style: AppTextStyles.labelSmall.copyWith(color: AppColors.goldAccent)),
                    ],
                  ],
                ),
                Text(lawyer.designation, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
                const SizedBox(height: AppDimensions.space2),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.goldAccent, size: 14),
                    const SizedBox(width: 4),
                    Text('${lawyer.rating}', style: AppTextStyles.labelSmall),
                    Text(' (${lawyer.reviewCount} reviews)', style: AppTextStyles.caption),
                    const SizedBox(width: AppDimensions.space3),
                    Icon(Icons.work_history, size: 12, color: AppColors.textTertiary),
                    const SizedBox(width: 2),
                    Text('${lawyer.experience} yrs exp', style: AppTextStyles.caption),
                  ],
                ),
                const SizedBox(height: AppDimensions.space2),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 12, color: AppColors.textTertiary),
                    const SizedBox(width: 2),
                    Text(lawyer.city, style: AppTextStyles.caption),
                    if (!lawyer.isAvailable) ...[
                      const SizedBox(width: AppDimensions.space3),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.warningLight,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                        ),
                        child: Text('Busy', style: AppTextStyles.labelSmall.copyWith(color: AppColors.warning)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppDimensions.space2),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: lawyer.specializations.map((s) => Chip(
                    label: Text(s, style: AppTextStyles.caption),
                    backgroundColor: AppColors.softMint,
                    side: BorderSide.none,
                    labelStyle: AppTextStyles.caption.copyWith(color: AppColors.primaryGreen),
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  )).toList(),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('PKR ${lawyer.fee}/consultation', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryGreen)),
              const SizedBox(height: AppDimensions.space2),
              Row(
                children: [
                  AppButton.outline(
                    text: 'Message',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => context.push('/chat/${lawyer.id}'),
                  ),
                  const SizedBox(width: AppDimensions.space2),
                  AppButton.primary(
                    text: 'Book',
                    isFullWidth: false,
                    size: ButtonSize.small,
                    onPressed: () => context.push('/lawyers/book-appointment/${lawyer.id}'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LawyerGridCard extends StatelessWidget {
  final _LawyerResult lawyer;

  const _LawyerGridCard({required this.lawyer});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push('/lawyers/profile/${lawyer.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: AppColors.softMint,
                child: Text(
                  lawyer.name.split(' ').map((n) => n[0]).take(2).join(),
                  style: AppTextStyles.headlineSmall.copyWith(color: AppColors.primaryGreen),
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
                    child: const Icon(Icons.verified, color: Colors.white, size: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(lawyer.name, style: AppTextStyles.labelMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(lawyer.designation, style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: AppDimensions.space2),
          Row(
            children: [
              const Icon(Icons.star, color: AppColors.goldAccent, size: 12),
              const SizedBox(width: 2),
              Text('${lawyer.rating}', style: AppTextStyles.caption),
              Text(' (${lawyer.reviewCount})', style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: AppDimensions.space1),
          Row(
            children: [
              Icon(Icons.work_history, size: 10, color: AppColors.textTertiary),
              const SizedBox(width: 2),
              Text('${lawyer.experience} yrs', style: AppTextStyles.caption),
            ],
          ),
          const Spacer(),
          Wrap(
            spacing: 3,
            runSpacing: 3,
            children: lawyer.specializations.take(2).map((s) => Chip(
              label: Text(s, style: AppTextStyles.caption.copyWith(fontSize: 9)),
              backgroundColor: AppColors.softMint,
              side: BorderSide.none,
              labelStyle: AppTextStyles.caption.copyWith(color: AppColors.primaryGreen, fontSize: 9),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )).toList(),
          ),
          const SizedBox(height: AppDimensions.space2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 10, color: AppColors.textTertiary),
                  const SizedBox(width: 2),
                  Text(lawyer.city, style: AppTextStyles.caption),
                ],
              ),
              Text('PKR ${lawyer.fee}', style: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryGreen)),
            ],
          ),
        ],
      ),
    );
  }
}