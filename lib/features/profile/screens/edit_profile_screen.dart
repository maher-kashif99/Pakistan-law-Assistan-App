import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../providers/app_providers.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  String _language = 'English';
  bool _saving = false;
  bool _loaded = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _city.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final user = ref.read(currentUserProvider);
    if (user == null) return;
    setState(() => _saving = true);
    try {
      await ref.read(currentUserProvider.notifier).saveUser(
            user.copyWith(
              fullName: _name.text.trim(),
              phoneNumber: _phone.text.trim(),
              city: _city.text.trim().isEmpty ? null : _city.text.trim(),
              preferredLanguage: _language,
              updatedAt: DateTime.now(),
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
      context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save profile: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    if (user != null && !_loaded) {
      _loaded = true;
      _name.text = user.fullName;
      _phone.text = user.phoneNumber;
      _city.text = user.city ?? '';
      _language = user.preferredLanguage ?? 'English';
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Edit Profile', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: user == null
          ? const Center(child: Text('Please sign in to edit your profile.'))
          : SingleChildScrollView(
              padding:
                  const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCard(
                      padding: const EdgeInsets.all(AppDimensions.space5),
                      child: Column(
                        children: [
                          TextFormField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                            cursorColor: AppColors.primaryGreen,
                                                        controller: _name,
                            decoration: const InputDecoration(
                              labelText: 'Full name',
                              prefixIcon: Icon(Icons.person_outline),
                            ),
                            validator: (v) => (v == null || v.trim().length < 3)
                                ? 'Enter your full name'
                                : null,
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          TextFormField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                            cursorColor: AppColors.primaryGreen,
                                                        initialValue: user.email,
                            enabled: false,
                            decoration: const InputDecoration(
                              labelText: 'Email (cannot be changed)',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          TextFormField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                            cursorColor: AppColors.primaryGreen,
                                                        controller: _phone,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              labelText: 'Phone number',
                              prefixIcon: Icon(Icons.phone_outlined),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 10)
                                    ? 'Enter a valid phone number'
                                    : null,
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          TextFormField(
style: const TextStyle(color: AppColors.textPrimary, fontSize: 16),
                            cursorColor: AppColors.primaryGreen,
                                                        controller: _city,
                            decoration: const InputDecoration(
                              labelText: 'City',
                              prefixIcon: Icon(Icons.location_city_outlined),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          DropdownButtonFormField<String>(
                            value: _language,
                            decoration: const InputDecoration(
                              labelText: 'Preferred language',
                              prefixIcon: Icon(Icons.language_outlined),
                            ),
                            items: const [
                              DropdownMenuItem(
                                  value: 'English', child: Text('English')),
                              DropdownMenuItem(
                                  value: 'Urdu', child: Text('Urdu')),
                            ],
                            onChanged: (v) =>
                                setState(() => _language = v ?? 'English'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimensions.space5),
                    AppButton.primary(
                      text: _saving ? 'Saving...' : 'Save Changes',
                      isLoading: _saving,
                      onPressed: _saving ? null : _save,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Saved lawyers — honest empty state until a backend/saved list exists.
class SavedLawyersScreen extends StatelessWidget {
  const SavedLawyersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Saved Lawyers', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.space6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bookmark_border_outlined,
                  size: 64, color: AppColors.textTertiary),
              const SizedBox(height: AppDimensions.space4),
              Text('No saved lawyers yet', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space2),
              Text(
                'Browse the lawyer directory and book a consultation. '
                'Profiles in this demo build are sample data.',
                style: AppTextStyles.bodySmall
                    .copyWith(color: AppColors.textTertiary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.space5),
              AppButton.primary(
                text: 'Find Lawyers',
                isFullWidth: false,
                onPressed: () => context.push('/lawyers'),
                leadingIcon: const Icon(Icons.gavel_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
