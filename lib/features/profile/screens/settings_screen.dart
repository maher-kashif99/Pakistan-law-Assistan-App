import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/services/firebase_service.dart';
import '../../../providers/app_providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _selectedLanguage = 'English';
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _appointmentReminders = true;
  bool _caseUpdates = true;
  bool _messageNotifications = true;
  bool _paymentNotifications = true;
  bool _biometricLogin = false;
  bool _twoFactorAuth = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Settings', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Account', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.person_outline,
                    title: 'Edit Profile',
                    subtitle: 'Update your personal information',
                    onTap: () => context.push('/profile/edit'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.lock_outline,
                    title: 'Change Password',
                    subtitle: 'Update your login password',
                    onTap: () => context.push('/reset-password'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.link_outlined,
                    title: 'Legal Disclaimer',
                    subtitle: 'General information, not legal advice',
                    onTap: () => context.push('/profile/disclaimer'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.cloud_outlined,
                    title: 'Cloud Sync (Firebase)',
                    subtitle: FirebaseService.available
                        ? 'Connected — account and data sync to Firestore'
                        : 'Not configured yet — running in local demo mode',
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(FirebaseService.available
                            ? 'Firebase is connected.'
                            : 'Add android/app/google-services.json to enable Firebase. See README.'),
                      ),
                    ),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.delete_outline,
                    title: 'Delete Account',
                    subtitle: 'Permanently delete your account',
                    isDestructive: true,
                    onTap: _showDeleteAccountDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Preferences', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.language_outlined,
                    title: 'Language',
                    subtitle: 'App language',
                    trailing: DropdownButton<String>(
                      value: _selectedLanguage,
                      underline: const SizedBox(),
                      items: ['English', 'Urdu']
                          .map(
                            (l) => DropdownMenuItem(value: l, child: Text(l)),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _selectedLanguage = value!),
                    ),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.palette_outlined,
                    title: 'Theme',
                    subtitle: 'Light theme (optimized for readability)',
                    trailing: const Icon(Icons.light_mode,
                        color: AppColors.primaryGreen),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Notifications', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(
                      'Push Notifications',
                      style: AppTextStyles.bodyMedium,
                    ),
                    subtitle: Text(
                      'Receive push notifications',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    value: _pushNotifications,
                    onChanged: (value) =>
                        setState(() => _pushNotifications = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: AppDimensions.space4),
                  SwitchListTile(
                    title: Text(
                      'Email Notifications',
                      style: AppTextStyles.bodyMedium,
                    ),
                    subtitle: Text(
                      'Receive email updates',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    value: _emailNotifications,
                    onChanged: (value) =>
                        setState(() => _emailNotifications = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: AppDimensions.space4),
                  SwitchListTile(
                    title: Text(
                      'SMS Notifications',
                      style: AppTextStyles.bodyMedium,
                    ),
                    subtitle: Text(
                      'Receive SMS alerts',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    value: _smsNotifications,
                    onChanged: (value) =>
                        setState(() => _smsNotifications = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: AppDimensions.space5),
                  Text('Notification Types', style: AppTextStyles.titleMedium),
                  const SizedBox(height: AppDimensions.space3),
                  SwitchListTile(
                    title: Text(
                      'Appointment Reminders',
                      style: AppTextStyles.bodyMedium,
                    ),
                    value: _appointmentReminders,
                    onChanged: (value) =>
                        setState(() => _appointmentReminders = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  SwitchListTile(
                    title: Text(
                      'Case Updates',
                      style: AppTextStyles.bodyMedium,
                    ),
                    value: _caseUpdates,
                    onChanged: (value) => setState(() => _caseUpdates = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  SwitchListTile(
                    title: Text(
                      'New Messages',
                      style: AppTextStyles.bodyMedium,
                    ),
                    value: _messageNotifications,
                    onChanged: (value) =>
                        setState(() => _messageNotifications = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  SwitchListTile(
                    title: Text(
                      'Payment Receipts',
                      style: AppTextStyles.bodyMedium,
                    ),
                    value: _paymentNotifications,
                    onChanged: (value) =>
                        setState(() => _paymentNotifications = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Security', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(
                      'Biometric Login',
                      style: AppTextStyles.bodyMedium,
                    ),
                    subtitle: Text(
                      'Use fingerprint or face ID',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    value: _biometricLogin,
                    onChanged: (value) =>
                        setState(() => _biometricLogin = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: AppDimensions.space4),
                  SwitchListTile(
                    title: Text(
                      'Two-Factor Authentication',
                      style: AppTextStyles.bodyMedium,
                    ),
                    subtitle: Text(
                      'Add extra security to your account',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                    value: _twoFactorAuth,
                    onChanged: (value) =>
                        setState(() => _twoFactorAuth = value),
                    activeColor: AppColors.primaryGreen,
                    contentPadding: EdgeInsets.zero,
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.devices_outlined,
                    title: 'Active Sessions',
                    subtitle: 'Manage logged-in devices',
                    onTap: () => _showActiveSessions(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Legal', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  _SettingsTile(
                    icon: Icons.policy_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'How we handle your data',
                    onTap: () => _openLegalUrl('privacy'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.description_outlined,
                    title: 'Terms & Conditions',
                    subtitle: 'Service terms and user agreement',
                    onTap: () => _openLegalUrl('terms'),
                  ),
                  const Divider(height: AppDimensions.space4),
                  _SettingsTile(
                    icon: Icons.info_outline,
                    title: 'About App',
                    subtitle: 'Version 1.0.0 • Build 100',
                    onTap: () => _showAboutDialog(),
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

  void _showActiveSessions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Active Sessions', style: AppTextStyles.headlineSmall),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _SessionItem(
              device: 'Current Device',
              location: 'Lahore, Pakistan',
              lastActive: 'Just now',
              isCurrent: true,
            ),
            _SessionItem(
              device: 'iPhone 14 Pro',
              location: 'Islamabad, Pakistan',
              lastActive: '2 hours ago',
              onRevoke: () {},
            ),
            _SessionItem(
              device: 'Windows Chrome',
              location: 'Karachi, Pakistan',
              lastActive: '1 day ago',
              onRevoke: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Close', style: AppTextStyles.link),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Delete Account',
          style: AppTextStyles.headlineSmall.copyWith(color: AppColors.error),
        ),
        content: Text(
          'This action is irreversible. All your data, cases, documents, and appointments will be permanently deleted.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Cancel', style: AppTextStyles.link),
          ),
          AppButton.primary(
            text: 'Delete Account',
            isFullWidth: false,
            color: AppColors.error,
            onPressed: () {
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account deletion requested')),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openLegalUrl(String type) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Opening $type...')));
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'About Pakistan Law Assistant',
          style: AppTextStyles.headlineSmall,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Version 1.0.0 (Build 100)', style: AppTextStyles.bodyMedium),
            const SizedBox(height: AppDimensions.space2),
            Text(
              'Your AI Legal Companion for Pakistani Law',
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: AppDimensions.space2),
            Text(
              '© 2026 Pakistan Law Assistant. All rights reserved.',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Close', style: AppTextStyles.link),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isDestructive;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.space3),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive ? AppColors.error : AppColors.primaryGreen,
              size: AppDimensions.iconMedium,
            ),
            const SizedBox(width: AppDimensions.space3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: isDestructive
                          ? AppColors.error
                          : AppColors.textPrimary,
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
            if (trailing != null)
              trailing!
            else
              const Icon(Icons.chevron_right, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

class _SessionItem extends StatelessWidget {
  final String device;
  final String location;
  final String lastActive;
  final bool isCurrent;
  final VoidCallback? onRevoke;

  const _SessionItem({
    required this.device,
    required this.location,
    required this.lastActive,
    this.isCurrent = false,
    this.onRevoke,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.space3),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(device, style: AppTextStyles.bodyMedium),
                    if (isCurrent) ...[
                      const SizedBox(width: AppDimensions.space2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.successLight,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusRound,
                          ),
                        ),
                        child: Text(
                          'Current',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  '$location • $lastActive',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (!isCurrent && onRevoke != null)
            TextButton(
              onPressed: onRevoke,
              child: Text(
                'Revoke',
                style: AppTextStyles.link.copyWith(color: AppColors.error),
              ),
            ),
        ],
      ),
    );
  }
}
