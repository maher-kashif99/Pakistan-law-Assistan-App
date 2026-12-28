import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';


class LawyerProfileScreen extends StatelessWidget {
  final String lawyerId;

  const LawyerProfileScreen({super.key, required this.lawyerId});

  @override
  Widget build(BuildContext context) {
    final lawyer = _getMockLawyer(lawyerId);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 140,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusXLarge)),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: AppDimensions.screenPaddingHorizontal,
                    right: AppDimensions.screenPaddingHorizontal,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: AppColors.softMint,
                          child: Text(
                            lawyer.name.split(' ').map((n) => n[0]).take(2).join(),
                            style: AppTextStyles.displaySmall.copyWith(color: AppColors.primaryGreen),
                          ),
                        ),
                        const SizedBox(width: AppDimensions.space4),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      lawyer.name,
                                      style: AppTextStyles.headlineMedium.copyWith(color: AppColors.textPrimary),
                                    ),
                                  ),
                                  if (lawyer.isVerified)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.goldAccent,
                                        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.verified, color: Colors.white, size: 14),
                                          const SizedBox(width: 4),
                                          Text('Verified', style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: AppDimensions.space1),
                              Text(lawyer.designation, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                              const SizedBox(height: AppDimensions.space1),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: AppColors.goldAccent, size: 16),
                                  const SizedBox(width: 4),
                                  Text('${lawyer.rating}', style: AppTextStyles.labelMedium),
                                  Text(' (${lawyer.reviewCount} reviews)', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary)),
                                  const SizedBox(width: AppDimensions.space3),
                                  Icon(Icons.work_history, size: 14, color: AppColors.textTertiary),
                                  const SizedBox(width: 2),
                                  Text('${lawyer.yearsOfExperience} yrs', style: AppTextStyles.bodySmall),
                                  const SizedBox(width: AppDimensions.space3),
                                  Icon(Icons.location_on_outlined, size: 14, color: AppColors.textTertiary),
                                  const SizedBox(width: 2),
                                  Text(lawyer.city, style: AppTextStyles.bodySmall),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                icon: const Icon(Icons.favorite_border),
                tooltip: 'Save to Favorites',
              ),
              IconButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                icon: const Icon(Icons.more_vert),
                tooltip: 'More Options',
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppDimensions.space2,
                    runSpacing: AppDimensions.space2,
                    children: lawyer.specializations.map((s) => Chip(
                      label: Text(s, style: AppTextStyles.labelSmall),
                      backgroundColor: AppColors.softMint,
                      side: BorderSide.none,
                      labelStyle: AppTextStyles.labelSmall.copyWith(color: AppColors.primaryGreen),
                      avatar: Icon(Icons.gavel, size: 14, color: AppColors.primaryGreen),
                    )).toList(),
                  ),
                  const SizedBox(height: AppDimensions.space5),

                  _buildSectionTitle('About'),
                  Text(lawyer.bio ?? 'Experienced advocate with a proven track record in handling complex legal matters. Committed to providing personalized legal solutions with integrity and professionalism.', style: AppTextStyles.bodyMedium),
                  const SizedBox(height: AppDimensions.space5),

                  _buildSectionTitle('Education & Bar'),
                  if (lawyer.education != null && lawyer.education!.isNotEmpty)
                    ...lawyer.education!.map((e) => _InfoRow(icon: Icons.school_outlined, title: 'Education', subtitle: e)),
                  if (lawyer.barAffiliations != null && lawyer.barAffiliations!.isNotEmpty)
                    ...lawyer.barAffiliations!.map((b) => _InfoRow(icon: Icons.gavel_outlined, title: 'Bar Affiliation', subtitle: b)),
                  const SizedBox(height: AppDimensions.space5),

                  _buildSectionTitle('Languages'),
                  Wrap(
                    spacing: AppDimensions.space2,
                    runSpacing: AppDimensions.space2,
                    children: (lawyer.languages ?? ['English', 'Urdu']).map((l) => Chip(
                      label: Text(l, style: AppTextStyles.labelSmall),
                      backgroundColor: AppColors.surfaceVariant,
                      side: BorderSide.none,
                    )).toList(),
                  ),
                  const SizedBox(height: AppDimensions.space5),

                  _buildSectionTitle('Consultation Details'),
                  _InfoRow(icon: Icons.attach_money, title: 'Consultation Fee', subtitle: 'PKR ${lawyer.consultationFee.toStringAsFixed(0)} per session'),
                  _InfoRow(icon: Icons.schedule, title: 'Duration', subtitle: '45-60 minutes per session'),
                  _InfoRow(icon: Icons.location_on_outlined, title: 'Office', subtitle: lawyer.officeAddress ?? 'Available for video/phone consultation'),
                  const SizedBox(height: AppDimensions.space5),

                  _buildSectionTitle('Client Reviews', action: TextButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This action needs a connected backend and is not available in the offline demo.'))),
                    child: Text('View All', style: AppTextStyles.link),
                  )),
                  ..._getMockReviews().map((review) => _ReviewCard(review: review)).toList(),
                  const SizedBox(height: AppDimensions.space6),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          border: Border(top: BorderSide(color: AppColors.divider)),
          boxShadow: AppDimensions.shadowMedium,
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: AppButton.outline(
                  text: 'Message',
                  onPressed: () => context.push('/chat/$lawyerId'),
                  leadingIcon: const Icon(Icons.chat_bubble_outline),
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: AppButton.primary(
                  text: 'Book Appointment',
                  onPressed: () => context.push('/lawyers/book-appointment/$lawyerId'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {Widget? action}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.titleMedium),
        if (action != null) action,
      ],
    );
  }

  _MockLawyer _getMockLawyer(String id) {
    return _MockLawyer(
      id: id,
      name: 'Barrister Ahmed Hassan',
      designation: 'Senior Advocate Supreme Court',
      yearsOfExperience: 25,
      rating: 4.9,
      reviewCount: 127,
      consultationFee: 15000,
      specializations: ['Constitutional Law', 'Civil Law', 'Corporate Law'],
      city: 'Islamabad',
      isVerified: true,
      bio: 'Senior Advocate with 25+ years of experience practicing in the Supreme Court of Pakistan and High Courts. Specializes in Constitutional Law, Civil Litigation, and Corporate Law. Former Assistant Attorney General. Published author on Pakistani constitutional jurisprudence. Committed to upholding justice and providing strategic legal counsel.',
      education: [
        'LL.M., Harvard Law School (2005)',
        'LL.B., University of the Punjab (1998)',
        'B.A. (Hons), Government College Lahore (1995)',
      ],
      barAffiliations: [
        'Pakistan Bar Council',
        'Supreme Court Bar Association',
        'Islamabad High Court Bar Association',
      ],
      languages: ['English', 'Urdu', 'Punjabi'],
      officeAddress: 'Chamber #15, Supreme Court Bar Association, Islamabad',
    );
  }

  List<_MockReview> _getMockReviews() {
    return [
      _MockReview(
        clientName: 'Muhammad Ali',
        rating: 5,
        comment: 'Exceptional legal counsel. Handled my constitutional petition with expertise and dedication. Highly recommended for complex matters.',
        date: DateTime.now().subtract(const Duration(days: 30)),
        tags: ['Professional', 'Knowledgeable', 'Responsive'],
      ),
      _MockReview(
        clientName: 'Sarah Khan',
        rating: 5,
        comment: 'Very thorough and professional. Explained everything clearly and kept me updated throughout the process.',
        date: DateTime.now().subtract(const Duration(days: 60)),
        tags: ['Clear Communication', 'Experienced'],
      ),
      _MockReview(
        clientName: 'Ahmed Raza',
        rating: 4,
        comment: 'Good experience overall. Fee is on the higher side but worth it for the quality of service.',
        date: DateTime.now().subtract(const Duration(days: 90)),
        tags: ['Experienced', 'Thorough'],
      ),
    ];
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: AppDimensions.iconMedium, color: AppColors.primaryGreen),
          const SizedBox(width: AppDimensions.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.labelSmall.copyWith(color: AppColors.textTertiary)),
                Text(subtitle, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final _MockReview review;

  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppDimensions.space4),
      margin: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.softMint,
                child: Text(
                  review.clientName[0],
                  style: AppTextStyles.labelMedium.copyWith(color: AppColors.primaryGreen),
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.clientName, style: AppTextStyles.bodyMedium),
                    Text(_formatDate(review.date), style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary)),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) => Icon(
                  Icons.star,
                  size: 16,
                  color: index < review.rating ? AppColors.goldAccent : AppColors.divider,
                )),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space3),
          Text(review.comment, style: AppTextStyles.bodyMedium),
          const SizedBox(height: AppDimensions.space2),
          Wrap(
            spacing: AppDimensions.space2,
            children: review.tags.map((tag) => Chip(
              label: Text(tag, style: AppTextStyles.caption),
              backgroundColor: AppColors.softMint,
              side: BorderSide.none,
              labelStyle: AppTextStyles.caption.copyWith(color: AppColors.primaryGreen),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            )).toList(),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inDays < 1) return 'Today';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return '${(diff.inDays / 30).floor()}mo ago';
  }
}

class _MockLawyer {
  final String id;
  final String name;
  final String designation;
  final int yearsOfExperience;
  final double rating;
  final int reviewCount;
  final double consultationFee;
  final List<String> specializations;
  final String city;
  final bool isVerified;
  final String? bio;
  final List<String>? education;
  final List<String>? barAffiliations;
  final List<String>? languages;
  final String? officeAddress;

  _MockLawyer({
    required this.id,
    required this.name,
    required this.designation,
    required this.yearsOfExperience,
    required this.rating,
    required this.reviewCount,
    required this.consultationFee,
    required this.specializations,
    required this.city,
    required this.isVerified,
    this.bio,
    this.education,
    this.barAffiliations,
    this.languages,
    this.officeAddress,
  });
}

class _MockReview {
  final String clientName;
  final int rating;
  final String comment;
  final DateTime date;
  final List<String> tags;

  _MockReview({
    required this.clientName,
    required this.rating,
    required this.comment,
    required this.date,
    required this.tags,
  });
}