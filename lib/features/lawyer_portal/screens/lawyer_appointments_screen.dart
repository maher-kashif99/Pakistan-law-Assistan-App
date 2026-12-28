import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../models/appointment.dart';
import '../../../providers/app_providers.dart';

/// Lawyer portal appointments: real bookings from the local database
/// (mirrored to Firestore when Firebase is configured), with
/// accept / reject / complete actions.
class LawyerAppointmentsScreen extends ConsumerStatefulWidget {
  const LawyerAppointmentsScreen({super.key});

  @override
  ConsumerState<LawyerAppointmentsScreen> createState() =>
      _LawyerAppointmentsScreenState();
}

class _LawyerAppointmentsScreenState
    extends ConsumerState<LawyerAppointmentsScreen> {
  List<Appointment> _appointments = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list =
        await ref.read(userAppointmentsProvider.notifier).fetchLawyerAppointments();
    if (mounted) {
      setState(() {
        _appointments = list;
        _loading = false;
      });
    }
  }

  Future<void> _setStatus(Appointment a, AppointmentStatus status) async {
    await ref
        .read(userAppointmentsProvider.notifier)
        .setAppointmentStatus(a.id, status);
    await _load();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Appointment ${status.displayName.toLowerCase()}.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pending = _appointments
        .where((a) => a.status == AppointmentStatus.pending)
        .toList();
    final others = _appointments
        .where((a) => a.status != AppointmentStatus.pending)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Appointments', style: AppTextStyles.headlineMedium),
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(
                    AppDimensions.screenPaddingHorizontal),
                children: [
                  Text('Pending Requests (${pending.length})',
                      style: AppTextStyles.titleLarge),
                  const SizedBox(height: AppDimensions.space3),
                  if (pending.isEmpty)
                    const Text(
                      'No pending appointment requests. New customer bookings will appear here.',
                      style: AppTextStyles.bodyMedium,
                    ),
                  ...pending.map((a) => _card(a, actions: true)),
                  const SizedBox(height: AppDimensions.space5),
                  Text('All Bookings (${others.length})',
                      style: AppTextStyles.titleLarge),
                  const SizedBox(height: AppDimensions.space3),
                  if (others.isEmpty)
                    const Text('No other bookings yet.',
                        style: AppTextStyles.bodyMedium),
                  ...others.map((a) => _card(a, actions: false)),
                ],
              ),
            ),
    );
  }

  Widget _card(Appointment a, {required bool actions}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space3),
      child: AppCard(
        padding: const EdgeInsets.all(AppDimensions.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    a.subject?.isNotEmpty == true
                        ? a.subject!
                        : 'General consultation',
                    style: AppTextStyles.titleMedium,
                  ),
                ),
                Chip(
                  label: Text(a.status.displayName),
                  backgroundColor: AppColors.softMint,
                  labelStyle: const TextStyle(
                      color: AppColors.textPrimary, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.space2),
            Text(
              '${DateFormat('EEE, d MMM yyyy').format(a.scheduledAt)} · '
              '${DateFormat('h:mm a').format(a.scheduledAt)} · ${a.type.displayName}',
              style: AppTextStyles.bodyMedium
                  .copyWith(color: AppColors.textSecondary),
            ),
            if (a.fee != null)
              Text('Fee: PKR ${a.fee!.toStringAsFixed(0)}',
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: AppColors.textSecondary)),
            if (actions) ...[
              const SizedBox(height: AppDimensions.space3),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () =>
                          _setStatus(a, AppointmentStatus.confirmed),
                      child: const Text('Accept'),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space2),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          _setStatus(a, AppointmentStatus.cancelled),
                      child: const Text('Reject'),
                    ),
                  ),
                ],
              ),
            ] else if (a.status == AppointmentStatus.confirmed) ...[
              const SizedBox(height: AppDimensions.space3),
              OutlinedButton(
                onPressed: () => _setStatus(a, AppointmentStatus.completed),
                child: const Text('Mark Completed'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
