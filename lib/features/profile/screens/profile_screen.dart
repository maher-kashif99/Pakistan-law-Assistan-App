import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../models/user.dart';
import '../../../providers/app_providers.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  XFile? _profileImage;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primaryGreen),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context, user),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingHorizontal,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 64),
                  Text(
                    user.fullName,
                    style: AppTextStyles.headlineMedium.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimensions.space2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.mail_outline,
                        size: 16,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          user.email,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textTertiary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  if (user.phoneNumber.isNotEmpty) ...[
                    const SizedBox(height: AppDimensions.space1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.phone_outlined,
                          size: 16,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          user.phoneNumber,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: AppDimensions.space3),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFE8A0), Color(0xFFF2C94C)],
                      ),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusRound,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          user.role == UserRole.lawyer
                              ? Icons.balance
                              : Icons.workspace_premium,
                          size: 16,
                          color: const Color(0xFF7A4A00),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          user.role == UserRole.lawyer
                              ? 'Advocate'
                              : 'Premium Member',
                          style: AppTextStyles.labelMedium.copyWith(
                            color: const Color(0xFF7A4A00),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space6),
                  _buildMenuSection('Account', [
                    _MenuItem(
                      icon: Icons.folder_outlined,
                      title: 'My Cases',
                      subtitle: 'View and manage your cases',
                      badge: '3',
                      onTap: () => context.push('/cases'),
                    ),
                    _MenuItem(
                      icon: Icons.calendar_month_outlined,
                      title: 'Appointments',
                      subtitle: 'Upcoming and past consultations',
                      badge: '2',
                      onTap: () => context.push('/lawyers/my-appointments'),
                    ),
                    _MenuItem(
                      icon: Icons.balance_outlined,
                      title: 'Saved Lawyers',
                      subtitle: 'Your favorite advocates',
                      onTap: () => context.push('/lawyers/saved'),
                    ),
                    _MenuItem(
                      icon: Icons.description_outlined,
                      title: 'Legal Documents',
                      subtitle: 'Generated and uploaded documents',
                      onTap: () => context.push('/documents'),
                    ),
                  ]),
                  _buildMenuSection('Support', [
                    _MenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'Notifications',
                      subtitle: 'Alerts and reminders',
                      badge: '5',
                      onTap: () => context.push('/profile/notifications'),
                    ),
                    _MenuItem(
                      icon: Icons.support_agent_outlined,
                      title: 'Help & Support',
                      subtitle: 'FAQs, contact us, report issues',
                      onTap: () => context.push('/profile/help'),
                    ),
                  ]),
                  _buildMenuSection('Settings', [
                    _MenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'Preferences, security, privacy',
                      onTap: () => context.push('/profile/settings'),
                    ),
                  ]),
                  const SizedBox(height: AppDimensions.space2),
                  AppButton.outline(
                    text: 'Logout',
                    onPressed: _showLogoutDialog,
                    color: AppColors.error,
                    leadingIcon: const Icon(
                      Icons.logout,
                      color: AppColors.error,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Dark green flag header with the avatar overlapping its bottom edge.
  Widget _buildHeader(BuildContext context, User user) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
            AppDimensions.screenPaddingHorizontal,
            MediaQuery.paddingOf(context).top + 16,
            AppDimensions.screenPaddingHorizontal,
            64,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF013D22),
            image: DecorationImage(
              image: AssetImage('assets/images/home_flag_bg.png'),
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile',
                    style: AppTextStyles.headlineLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 48,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4A017),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                onPressed: () => _editProfile(context, user),
                tooltip: 'Edit Profile',
                style: IconButton.styleFrom(
                  backgroundColor: const Color(
                    0xFF013D22,
                  ).withValues(alpha: 0.55),
                  side: const BorderSide(color: Color(0xFFD4A017)),
                ),
                icon: const Icon(Icons.edit_outlined, color: Color(0xFFF2C94C)),
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: -52,
          child: Center(
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFE8A0), Color(0xFFD4A017)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.18),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 52,
                    backgroundColor: const Color(0xFF013D22),
                    backgroundImage: _profileImage != null
                        ? FileImage(File(_profileImage!.path))
                        : (user.profileImageUrl != null
                              ? NetworkImage(user.profileImageUrl!)
                              : null),
                    child: _profileImage == null && user.profileImageUrl == null
                        ? Text(
                            user.fullName.isNotEmpty
                                ? user.fullName[0].toUpperCase()
                                : 'U',
                            style: AppTextStyles.displaySmall.copyWith(
                              color: const Color(0xFFF2C94C),
                              fontWeight: FontWeight.w800,
                            ),
                          )
                        : null,
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: InkWell(
                    onTap: _pickImage,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFE8A0), Color(0xFFF2C94C)],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: Color(0xFF013D22),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuSection(String title, List<_MenuItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 6, bottom: 14),
          width: 44,
          height: 3,
          decoration: BoxDecoration(
            color: const Color(0xFFD4A017),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        ...items.map((item) => _MenuCard(item: item)),
        const SizedBox(height: AppDimensions.space4),
      ],
    );
  }

  void _editProfile(BuildContext context, User user) {
    context.push('/profile/edit');
  }

  void _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image != null) {
      setState(() => _profileImage = image);
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout', style: AppTextStyles.headlineSmall),
        content: Text(
          'Are you sure you want to logout?',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Cancel', style: AppTextStyles.link),
          ),
          AppButton.primary(
            text: 'Logout',
            isFullWidth: false,
            onPressed: () {
              context.pop();
              ref.read(authProvider.notifier).signOut();
              context.go('/welcome');
            },
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? badge;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.badge,
    required this.onTap,
  });
}

class _MenuCard extends StatelessWidget {
  final _MenuItem item;

  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(AppDimensions.space4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFD4A017).withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: const BoxDecoration(
                    color: AppColors.softMint,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.icon,
                    color: AppColors.primaryGreen,
                    size: 23,
                  ),
                ),
                const SizedBox(width: AppDimensions.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        item.subtitle,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (item.badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radiusRound,
                      ),
                    ),
                    child: Text(
                      item.badge!,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                const SizedBox(width: AppDimensions.space2),
                const Icon(Icons.chevron_right, color: Color(0xFFD4A017)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
