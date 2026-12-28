import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_input_field.dart';
import '../../../models/index.dart';
import '../../../providers/app_providers.dart';

class BookAppointmentScreen extends ConsumerStatefulWidget {
  final String lawyerId;

  const BookAppointmentScreen({super.key, required this.lawyerId});

  @override
  ConsumerState<BookAppointmentScreen> createState() =>
      _BookAppointmentScreenState();
}

class _BookAppointmentScreenState
    extends ConsumerState<BookAppointmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay? _selectedTime;
  AppointmentType _selectedType = AppointmentType.videoCall;
  String? _selectedCaseId;
  bool _isLoading = false;

  final List<String> _availableSlots = [
    '09:00 AM',
    '09:30 AM',
    '10:00 AM',
    '10:30 AM',
    '11:00 AM',
    '11:30 AM',
    '02:00 PM',
    '02:30 PM',
    '03:00 PM',
    '03:30 PM',
    '04:00 PM',
    '04:30 PM',
  ];

  final List<String> _bookedSlots = ['10:00 AM', '02:30 PM', '04:00 PM'];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lawyer = _getMockLawyer(widget.lawyerId);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Book Appointment', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPaddingHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCard(
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Row(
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
                    const SizedBox(width: AppDimensions.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lawyer.name, style: AppTextStyles.titleMedium),
                          Text(
                            lawyer.designation,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'PKR ${lawyer.consultationFee.toStringAsFixed(0)}',
                          style: AppTextStyles.labelMedium.copyWith(
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        Text(
                          '/ consultation',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.space5),

              Text('Select Date', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildDatePicker(),
              const SizedBox(height: AppDimensions.space5),

              Text('Available Time Slots', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildTimeSlots(),
              const SizedBox(height: AppDimensions.space5),

              Text('Consultation Type', style: AppTextStyles.titleMedium),
              const SizedBox(height: AppDimensions.space3),
              _buildConsultationType(),
              const SizedBox(height: AppDimensions.space5),

              AppInputField(
                label: 'Subject / Notes (Optional)',
                hint: 'Briefly describe what you want to discuss...',
                controller: _notesController,
                maxLines: 3,
                minLines: 2,
              ),
              const SizedBox(height: AppDimensions.space5),

              Text(
                'Link to Existing Case (Optional)',
                style: AppTextStyles.titleMedium,
              ),
              const SizedBox(height: AppDimensions.space3),
              _buildCaseSelector(),
              const SizedBox(height: AppDimensions.space5),

              AppCard(
                padding: const EdgeInsets.all(AppDimensions.space4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Booking Summary', style: AppTextStyles.titleMedium),
                    const SizedBox(height: AppDimensions.space3),
                    _SummaryRow(label: 'Lawyer', value: lawyer.name),
                    _SummaryRow(
                      label: 'Date',
                      value: DateFormat(
                        'EEEE, MMM d, yyyy',
                      ).format(_selectedDate),
                    ),
                    _SummaryRow(
                      label: 'Time',
                      value: _selectedTime?.format(context) ?? 'Not selected',
                    ),
                    _SummaryRow(
                      label: 'Type',
                      value: _selectedType.displayName,
                    ),
                    _SummaryRow(
                      label: 'Fee',
                      value: 'PKR ${lawyer.consultationFee.toStringAsFixed(0)}',
                      isHighlighted: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.space5),

              AppButton.primary(
                text: 'Confirm Booking',
                isLoading: _isLoading,
                onPressed: _selectedTime != null ? _confirmBooking : null,
              ),
              const SizedBox(height: AppDimensions.space4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 14,
        itemBuilder: (context, index) {
          final date = DateTime.now().add(Duration(days: index + 1));
          final isSelected = _isSameDay(date, _selectedDate);
          final isToday = _isSameDay(date, DateTime.now());

          return GestureDetector(
            onTap: () => setState(() {
              _selectedDate = date;
              _selectedTime = null;
            }),
            child: Container(
              width: 70,
              margin: EdgeInsets.only(
                right: index == 13 ? 0 : AppDimensions.space2,
              ),
              padding: const EdgeInsets.all(AppDimensions.space3),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryGreen
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryGreen
                      : (isToday
                            ? AppColors.primaryGreen
                            : AppColors.borderLight),
                  width: isSelected || isToday ? 2 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEE').format(date),
                    style: AppTextStyles.caption.copyWith(
                      color: isSelected
                          ? Colors.white
                          : (isToday
                                ? AppColors.primaryGreen
                                : AppColors.textTertiary),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('d').format(date),
                    style: AppTextStyles.headlineSmall.copyWith(
                      color: isSelected
                          ? Colors.white
                          : (isToday
                                ? AppColors.primaryGreen
                                : AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    DateFormat('MMM').format(date),
                    style: AppTextStyles.caption.copyWith(
                      color: isSelected
                          ? Colors.white70
                          : (isToday
                                ? AppColors.primaryGreen
                                : AppColors.textTertiary),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTimeSlots() {
    return Wrap(
      spacing: AppDimensions.space2,
      runSpacing: AppDimensions.space2,
      children: _availableSlots.map((slot) {
        final isBooked = _bookedSlots.contains(slot);
        final isSelected = _selectedTime?.format(context) == slot;

        return GestureDetector(
          onTap: isBooked
              ? null
              : () {
                  final parts = slot.split(' ');
                  final timeParts = parts[0].split(':');
                  final hour = int.parse(timeParts[0]);
                  final minute = int.parse(timeParts[1]);
                  final isPM = parts[1] == 'PM';

                  setState(() {
                    _selectedTime = TimeOfDay(
                      hour: isPM && hour != 12
                          ? hour + 12
                          : (hour == 12 && !isPM ? 0 : hour),
                      minute: minute,
                    );
                  });
                },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryGreen
                  : (isBooked
                        ? AppColors.surfaceVariant
                        : AppColors.cardBackground),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryGreen
                    : (isBooked ? AppColors.divider : AppColors.borderLight),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Text(
              slot,
              style: AppTextStyles.labelSmall.copyWith(
                color: isSelected
                    ? Colors.white
                    : (isBooked
                          ? AppColors.textTertiary
                          : AppColors.textPrimary),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildConsultationType() {
    return Row(
      children: AppointmentType.values.map((type) {
        final isSelected = _selectedType == type;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: type == AppointmentType.values.last
                  ? 0
                  : AppDimensions.space2,
            ),
            child: InkWell(
              onTap: () => setState(() => _selectedType = type),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.space3),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.softMint
                      : AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusMedium,
                  ),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : AppColors.borderLight,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      type.icon,
                      color: isSelected
                          ? AppColors.primaryGreen
                          : AppColors.textTertiary,
                      size: 24,
                    ),
                    const SizedBox(height: AppDimensions.space2),
                    Text(
                      type.displayName,
                      style: AppTextStyles.labelSmall.copyWith(
                        color: isSelected
                            ? AppColors.primaryGreen
                            : AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCaseSelector() {
    final cases = [
      {'id': '1', 'title': 'Property Dispute - Case #00124'},
      {'id': '2', 'title': 'Divorce Proceedings - Case #00156'},
    ];

    return DropdownButtonFormField<String>(
      value: _selectedCaseId,
      decoration: InputDecoration(
        hintText: 'Select a case or create new',
        prefixIcon: const Icon(
          Icons.folder_outlined,
          color: AppColors.primaryGreen,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          borderSide: const BorderSide(
            color: AppColors.primaryGreen,
            width: 1.5,
          ),
        ),
        filled: true,
        fillColor: AppColors.cardBackground,
      ),
      items: [
        const DropdownMenuItem(
          value: null,
          child: Text('No case - General consultation'),
        ),
        ...cases.map(
          (c) => DropdownMenuItem(value: c['id'], child: Text(c['title']!)),
        ),
      ],
      onChanged: (value) => setState(() => _selectedCaseId = value),
    );
  }

  void _confirmBooking() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedTime == null) return;

    setState(() => _isLoading = true);

    try {
      final currentUser = ref.read(currentUserProvider);
      final lawyer = _getMockLawyer(widget.lawyerId);
      final scheduledAt = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      final appointment = Appointment(
            id: 'apt_${DateTime.now().millisecondsSinceEpoch}',
            clientId: currentUser?.id ?? 'guest',
            lawyerId: widget.lawyerId,
            lawyer: lawyer,
            scheduledAt: scheduledAt,
            duration: const Duration(minutes: 45),
            type: _selectedType,
            status: AppointmentStatus.pending,
            subject: _notesController.text.isNotEmpty
                ? _notesController.text
                : null,
            fee: lawyer.consultationFee,
            caseId: _selectedCaseId,
            createdAt: DateTime.now(),
          );
      await ref
          .read(userAppointmentsProvider.notifier)
          .createAppointment(appointment);
      if (mounted) {
        context.go(
          '/lawyers/appointment-confirmation',
          extra: {'appointment': appointment},
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Booking failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Lawyer _getMockLawyer(String id) {
    return Lawyer(
      id: id,
      user: const User(
        id: 'lawyer_user_1',
        email: 'lawyer@example.com',
        fullName: 'Barrister Ahmed Hassan',
        phoneNumber: '+923001234567',
        role: UserRole.lawyer,
      ),
      specialization: 'Corporate & Constitutional Law',
      yearsOfExperience: 15,
      consultationFee: 15000,
      rating: 4.9,
      reviewCount: 120,
      isVerified: true,
      isAvailable: true,
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isHighlighted;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style:
                (isHighlighted
                        ? AppTextStyles.labelMedium
                        : AppTextStyles.bodyMedium)
                    .copyWith(
                      color: isHighlighted
                          ? AppColors.primaryGreen
                          : AppColors.textPrimary,
                    ),
          ),
        ],
      ),
    );
  }
}

class _MockLawyer {
  final String id;
  final String name;
  final String designation;
  final double consultationFee;

  _MockLawyer({
    required this.id,
    required this.name,
    required this.designation,
    required this.consultationFee,
  });
}
