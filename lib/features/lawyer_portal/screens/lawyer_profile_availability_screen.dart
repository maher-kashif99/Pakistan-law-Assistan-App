import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../providers/app_providers.dart';

class LawyerProfileAvailabilityScreen extends ConsumerStatefulWidget {
  const LawyerProfileAvailabilityScreen({super.key});

  @override
  ConsumerState<LawyerProfileAvailabilityScreen> createState() =>
      _LawyerProfileAvailabilityScreenState();
}

class _LawyerProfileAvailabilityScreenState
    extends ConsumerState<LawyerProfileAvailabilityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _licenseController = TextEditingController();
  final _specializationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _feeController = TextEditingController();
  final _officeAddressController = TextEditingController();

  List<String> _education = [];
  final _educationController = TextEditingController();
  List<String> _barAffiliations = [];
  final _barAffiliationController = TextEditingController();
  List<String> _languages = ['English', 'Urdu'];
  List<String> _practiceAreas = [];

  XFile? _profileImage;
  bool _isVerified = true;
  double _rating = 4.9;
  int _reviewCount = 127;

  final Map<String, List<_TimeSlot>> _weeklySchedule = {
    'Monday': [_TimeSlot('09:00', '13:00'), _TimeSlot('14:00', '18:00')],
    'Tuesday': [_TimeSlot('09:00', '13:00'), _TimeSlot('14:00', '18:00')],
    'Wednesday': [_TimeSlot('09:00', '13:00'), _TimeSlot('14:00', '18:00')],
    'Thursday': [_TimeSlot('09:00', '13:00'), _TimeSlot('14:00', '18:00')],
    'Friday': [_TimeSlot('09:00', '13:00')],
    'Saturday': [_TimeSlot('10:00', '14:00')],
    'Sunday': [],
  };

  Map<String, List<_TimeSlot>> _holidays = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadProfile();
  }

  void _loadProfile() {
    final user = ref.read(currentUserProvider);
    if (user != null) {
      _nameController.text = user.fullName;
      _bioController.text = user.bio ?? '';
      _licenseController.text = user.barCouncilNumber ?? '';
      _specializationController.text = user.specialization ?? '';
      _experienceController.text = user.yearsOfExperience?.toString() ?? '';
      _feeController.text = user.consultationFee?.toString() ?? '';
      _education = user.education ?? [];
      _barAffiliations = user.barAffiliations ?? [];
      _languages = user.languages ?? ['English', 'Urdu'];
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _nameController.dispose();
    _bioController.dispose();
    _licenseController.dispose();
    _specializationController.dispose();
    _experienceController.dispose();
    _feeController.dispose();
    _officeAddressController.dispose();
    _educationController.dispose();
    _barAffiliationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Profile & Availability',
          style: AppTextStyles.headlineMedium,
        ),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Profile'),
            Tab(text: 'Availability'),
          ],
          indicatorColor: AppColors.primaryGreen,
          labelColor: AppColors.primaryGreen,
          unselectedLabelColor: AppColors.textTertiary,
        ),
        actions: [
          TextButton(
            onPressed: () => context.push('/lawyer/profile/public'),
            child: Text('Preview', style: AppTextStyles.link),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildProfileTab(), _buildAvailabilityTab()],
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.softMint,
                    backgroundImage: _profileImage != null
                        ? FileImage(File(_profileImage!.path))
                        : null,
                    child: _profileImage == null
                        ? const Icon(
                            Icons.person,
                            size: 50,
                            color: AppColors.primaryGreen,
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.space5),

            if (_isVerified)
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusRound,
                    ),
                    border: Border.all(color: AppColors.goldAccent),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.verified,
                        color: AppColors.goldAccent,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Verified Lawyer',
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.goldAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: AppDimensions.space5),

            Text('Basic Information', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space4),

            AppInputField(
              label: 'Full Name',
              hint: 'Enter your full name',
              controller: _nameController,
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: AppDimensions.space4),

            AppInputField(
              label: 'Bar Council License Number',
              hint: 'e.g., PBC-12345',
              controller: _licenseController,
              prefixIcon: const Icon(Icons.badge_outlined),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: AppDimensions.space4),

            AppInputField(
              label: 'Specialization',
              hint: 'e.g., Criminal, Family Law, Corporate',
              controller: _specializationController,
              prefixIcon: const Icon(Icons.gavel_outlined),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: AppDimensions.space4),

            Row(
              children: [
                Expanded(
                  child: AppInputField(
                    label: 'Years of Experience',
                    hint: 'e.g., 10',
                    controller: _experienceController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.work_history),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: AppDimensions.space4),
                Expanded(
                  child: AppInputField(
                    label: 'Consultation Fee (PKR)',
                    hint: 'e.g., 5000',
                    controller: _feeController,
                    keyboardType: TextInputType.number,
                    prefixIcon: const Icon(Icons.currency_rupee),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space4),

            AppInputField(
              label: 'Office Address',
              hint: 'Complete office address',
              controller: _officeAddressController,
              maxLines: 2,
              prefixIcon: const Icon(Icons.location_on_outlined),
            ),
            const SizedBox(height: AppDimensions.space4),

            AppTextArea(
              label: 'Bio / About',
              hint: 'Tell clients about your experience and approach...',
              controller: _bioController,
              maxLines: 4,
            ),
            const SizedBox(height: AppDimensions.space6),

            Text('Education', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            _buildEditableList(
              title: 'Education',
              items: _education,
              controller: _educationController,
              hint: 'e.g., LL.M., Harvard Law School (2005)',
              onAdd: (value) => setState(() => _education.add(value)),
              onRemove: (index) => setState(() => _education.removeAt(index)),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Bar Affiliations', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            _buildEditableList(
              title: 'Bar Affiliations',
              items: _barAffiliations,
              controller: _barAffiliationController,
              hint: 'e.g., Pakistan Bar Council',
              onAdd: (value) => setState(() => _barAffiliations.add(value)),
              onRemove: (index) =>
                  setState(() => _barAffiliations.removeAt(index)),
            ),
            const SizedBox(height: AppDimensions.space5),

            Text('Languages', style: AppTextStyles.headlineSmall),
            const SizedBox(height: AppDimensions.space3),
            Wrap(
              spacing: AppDimensions.space2,
              runSpacing: AppDimensions.space2,
              children:
                  [
                    'English',
                    'Urdu',
                    'Punjabi',
                    'Sindhi',
                    'Pashto',
                    'Balochi',
                  ].map((lang) {
                    final isSelected = _languages.contains(lang);
                    return FilterChip(
                      label: Text(lang),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          if (selected)
                            _languages.add(lang);
                          else
                            _languages.remove(lang);
                        });
                      },
                      selectedColor: AppColors.softMint,
                      checkmarkColor: AppColors.primaryGreen,
                      backgroundColor: AppColors.cardBackground,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryGreen
                            : AppColors.borderLight,
                      ),
                    );
                  }).toList(),
            ),
            const SizedBox(height: AppDimensions.space6),

            AppButton.primary(text: 'Save Profile', onPressed: _saveProfile),
            const SizedBox(height: AppDimensions.space4),
            AppButton.outline(
              text: 'Logout',
              onPressed: _showLogoutDialog,
              leadingIcon: const Icon(Icons.logout_rounded),
            ),
            const SizedBox(height: AppDimensions.space4),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Logout', style: AppTextStyles.headlineSmall),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await ref.read(authProvider.notifier).signOut();
              if (mounted) context.go('/welcome');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Schedule', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space2),
          Text(
            'Set your available hours for consultations. Clients can only book during these times.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: AppDimensions.space4),

          ..._weeklySchedule.keys.map((day) => _buildDaySchedule(day)).toList(),

          const SizedBox(height: AppDimensions.space6),

          Text('Holiday Overrides', style: AppTextStyles.headlineSmall),
          const SizedBox(height: AppDimensions.space2),
          Text(
            'Add exceptions for holidays, court dates, or personal leave.',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: AppDimensions.space4),

          ..._holidays.entries
              .map(
                (entry) => _HolidayCard(
                  date: entry.key,
                  slots: entry.value,
                  onRemove: () => setState(() => _holidays.remove(entry.key)),
                ),
              )
              .toList(),

          if (_holidays.isEmpty)
            AppCard(
              padding: const EdgeInsets.all(AppDimensions.space4),
              child: Column(
                children: [
                  const Icon(
                    Icons.event_busy,
                    size: 48,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(height: AppDimensions.space3),
                  Text('No holiday overrides', style: AppTextStyles.bodyMedium),
                  const SizedBox(height: AppDimensions.space3),
                  AppButton.outline(
                    text: 'Add Holiday',
                    isFullWidth: false,
                    onPressed: _addHoliday,
                  ),
                ],
              ),
            ),

          const SizedBox(height: AppDimensions.space4),

          Row(
            children: [
              Expanded(
                child: AppButton.outline(
                  text: 'Add Holiday',
                  onPressed: _addHoliday,
                ),
              ),
              const SizedBox(width: AppDimensions.space3),
              Expanded(
                child: AppButton.primary(
                  text: 'Save Availability',
                  onPressed: _saveAvailability,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.space4),
        ],
      ),
    );
  }

  Widget _buildDaySchedule(String day) {
    final slots = _weeklySchedule[day] ?? [];
    final isWeekend = day == 'Saturday' || day == 'Sunday';

    return AppCard(
      margin: const EdgeInsets.only(bottom: AppDimensions.space3),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  day,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: isWeekend
                        ? AppColors.textTertiary
                        : AppColors.textPrimary,
                  ),
                ),
              ),
              Switch(
                value: slots.isNotEmpty,
                onChanged: (value) {
                  setState(() {
                    if (value) {
                      _weeklySchedule[day] = [
                        _TimeSlot('09:00', '13:00'),
                        _TimeSlot('14:00', '17:00'),
                      ];
                    } else {
                      _weeklySchedule[day] = [];
                    }
                  });
                },
                activeColor: AppColors.primaryGreen,
              ),
            ],
          ),
          if (slots.isNotEmpty) ...[
            const SizedBox(height: AppDimensions.space3),
            ...slots.asMap().entries.map((entry) {
              final index = entry.key;
              final slot = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.space2),
                child: Row(
                  children: [
                    Expanded(
                      child: AppInputField(
                        label: 'Start',
                        hint: '09:00',
                        controller: TextEditingController(text: slot.start),
                        onChanged: (v) => setState(
                          () => _weeklySchedule[day]![index] = _TimeSlot(
                            v,
                            slot.end,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space2),
                    const Text('to', style: AppTextStyles.bodyMedium),
                    const SizedBox(width: AppDimensions.space2),
                    Expanded(
                      child: AppInputField(
                        label: 'End',
                        hint: '13:00',
                        controller: TextEditingController(text: slot.end),
                        onChanged: (v) => setState(
                          () => _weeklySchedule[day]![index] = _TimeSlot(
                            slot.start,
                            v,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space2),
                    IconButton(
                      onPressed: () =>
                          setState(() => _weeklySchedule[day]!.removeAt(index)),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: AppColors.error,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppButton.outline(
                  text: '+ Add Slot',
                  isFullWidth: false,
                  size: ButtonSize.small,
                  onPressed: () => setState(
                    () =>
                        _weeklySchedule[day]!.add(_TimeSlot('09:00', '10:00')),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEditableList({
    required String title,
    required List<String> items,
    required TextEditingController controller,
    required String hint,
    required Function(String) onAdd,
    required Function(int) onRemove,
  }) {
    return Column(
      children: [
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: AppDimensions.space2),
            child: Row(
              children: [
                Expanded(child: Text(item, style: AppTextStyles.bodyMedium)),
                IconButton(
                  onPressed: () => onRemove(index),
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
        Row(
          children: [
            Expanded(
              child: TextField(
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                ),
                cursorColor: AppColors.primaryGreen,
                controller: controller,
                decoration: InputDecoration(
                  hintText: hint,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusMedium,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.cardBackground,
                ),
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    onAdd(value);
                    controller.clear();
                  }
                },
              ),
            ),
            const SizedBox(width: AppDimensions.space2),
            AppButton.primary(
              text: 'Add',
              isFullWidth: false,
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  onAdd(controller.text);
                  controller.clear();
                }
              },
            ),
          ],
        ),
      ],
    );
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

  void _addHoliday() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Holiday Override', style: AppTextStyles.headlineSmall),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
              cursorColor: AppColors.primaryGreen,
              decoration: InputDecoration(
                labelText: 'Date (YYYY-MM-DD)',
                hintText: '2026-12-25',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.space3),
            TextField(
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
              cursorColor: AppColors.primaryGreen,
              decoration: InputDecoration(
                labelText: 'Reason',
                hintText: 'e.g., Christmas, Court Holiday',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text('Cancel', style: AppTextStyles.link),
          ),
          AppButton.primary(
            text: 'Add',
            isFullWidth: false,
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }

  void _saveProfile() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved successfully!')),
    );
  }

  void _saveAvailability() async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Availability saved successfully!')),
    );
  }
}

class _TimeSlot {
  String start;
  String end;

  _TimeSlot(this.start, this.end);
}

class _HolidayCard extends StatelessWidget {
  final String date;
  final List<_TimeSlot> slots;
  final VoidCallback onRemove;

  const _HolidayCard({
    required this.date,
    required this.slots,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.only(bottom: AppDimensions.space3),
      padding: const EdgeInsets.all(AppDimensions.space4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: AppTextStyles.titleMedium),
                Text(
                  '${slots.length} time slot${slots.length > 1 ? 's' : ''} blocked',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
          ),
        ],
      ),
    );
  }
}
