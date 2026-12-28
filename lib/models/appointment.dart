import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';
import 'lawyer.dart';

part 'appointment.freezed.dart';
part 'appointment.g.dart';

Lawyer? _lawyerFromJson(Map<String, dynamic>? json) {
  if (json == null) return null;
  return Lawyer.fromJson(json);
}

Map<String, dynamic>? _lawyerToJson(Lawyer? lawyer) {
  if (lawyer == null) return null;
  return lawyer.toJson();
}

@freezed
abstract class Appointment with _$Appointment {
  const factory Appointment({
    required String id,
    required String clientId,
    required String lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    required DateTime scheduledAt,
    required Duration duration,
    required AppointmentType type,
    required AppointmentStatus status,
    String? subject,
    String? notes,
    String? meetingLink,
    String? location,
    double? fee,
    String? paymentId,
    PaymentStatus? paymentStatus,
    String? caseId,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    String? cancellationReason,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Appointment;

  factory Appointment.fromJson(Map<String, dynamic> json) => _$AppointmentFromJson(json);
}

enum AppointmentType {
  @JsonValue('office_visit')
  officeVisit,
  @JsonValue('phone_call')
  phoneCall,
  @JsonValue('video_call')
  videoCall,
}

extension AppointmentTypeExtension on AppointmentType {
  String get displayName {
    switch (this) {
      case AppointmentType.officeVisit:
        return 'Office Visit';
      case AppointmentType.phoneCall:
        return 'Phone Call';
      case AppointmentType.videoCall:
        return 'Video Call';
    }
  }

  IconData get icon {
    switch (this) {
      case AppointmentType.officeVisit:
        return Icons.location_on_outlined;
      case AppointmentType.phoneCall:
        return Icons.phone_outlined;
      case AppointmentType.videoCall:
        return Icons.videocam_outlined;
    }
  }
}

enum AppointmentStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('rescheduled')
  rescheduled,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('completed')
  completed,
  @JsonValue('no_show')
  noShow,
}

extension AppointmentStatusExtension on AppointmentStatus {
  String get displayName {
    switch (this) {
      case AppointmentStatus.pending:
        return 'Pending';
      case AppointmentStatus.confirmed:
        return 'Confirmed';
      case AppointmentStatus.rescheduled:
        return 'Rescheduled';
      case AppointmentStatus.cancelled:
        return 'Cancelled';
      case AppointmentStatus.completed:
        return 'Completed';
      case AppointmentStatus.noShow:
        return 'No Show';
    }
  }

  Color get color {
    switch (this) {
      case AppointmentStatus.pending:
        return const Color(0xFFD97706); // warning
      case AppointmentStatus.confirmed:
        return const Color(0xFF059669); // success
      case AppointmentStatus.rescheduled:
        return const Color(0xFF0284C7); // info
      case AppointmentStatus.cancelled:
        return const Color(0xFFDC2626); // error
      case AppointmentStatus.completed:
        return const Color(0xFF059669); // success
      case AppointmentStatus.noShow:
        return const Color(0xFFDC2626); // error
    }
  }
}

enum PaymentStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('paid')
  paid,
  @JsonValue('failed')
  failed,
  @JsonValue('refunded')
  refunded,
  @JsonValue('partial')
  partial,
}