import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/material.dart';

part 'notification.freezed.dart';
part 'notification.g.dart';

@freezed
abstract class Notification with _$Notification {
  const factory Notification({
    required String id,
    required String userId,
    required NotificationType type,
    required String title,
    required String body,
    String? imageUrl,
    String? actionUrl,
    Map<String, dynamic>? data,
    required bool isRead,
    DateTime? readAt,
    DateTime? createdAt,
  }) = _Notification;

  factory Notification.fromJson(Map<String, dynamic> json) => _$NotificationFromJson(json);
}

enum NotificationType {
  @JsonValue('appointment_reminder')
  appointmentReminder,
  @JsonValue('hearing_date')
  hearingDate,
  @JsonValue('case_update')
  caseUpdate,
  @JsonValue('new_message')
  newMessage,
  @JsonValue('payment_receipt')
  paymentReceipt,
  @JsonValue('document_status')
  documentStatus,
  @JsonValue('hire_request')
  hireRequest,
  @JsonValue('appointment_request')
  appointmentRequest,
  @JsonValue('review_request')
  reviewRequest,
  @JsonValue('system')
  system,
  @JsonValue('promotional')
  promotional,
}

extension NotificationTypeExtension on NotificationType {
  String get displayName {
    switch (this) {
      case NotificationType.appointmentReminder:
        return 'Appointment Reminder';
      case NotificationType.hearingDate:
        return 'Hearing Date';
      case NotificationType.caseUpdate:
        return 'Case Update';
      case NotificationType.newMessage:
        return 'New Message';
      case NotificationType.paymentReceipt:
        return 'Payment Receipt';
      case NotificationType.documentStatus:
        return 'Document Status';
      case NotificationType.hireRequest:
        return 'Hire Request';
      case NotificationType.appointmentRequest:
        return 'Appointment Request';
      case NotificationType.reviewRequest:
        return 'Review Request';
      case NotificationType.system:
        return 'System';
      case NotificationType.promotional:
        return 'Promotional';
    }
  }

  IconData get icon {
    switch (this) {
      case NotificationType.appointmentReminder:
        return Icons.event;
      case NotificationType.hearingDate:
        return Icons.gavel;
      case NotificationType.caseUpdate:
        return Icons.folder;
      case NotificationType.newMessage:
        return Icons.chat;
      case NotificationType.paymentReceipt:
        return Icons.receipt;
      case NotificationType.documentStatus:
        return Icons.description;
      case NotificationType.hireRequest:
        return Icons.person_add;
      case NotificationType.appointmentRequest:
        return Icons.calendar_month;
      case NotificationType.reviewRequest:
        return Icons.star;
      case NotificationType.system:
        return Icons.info;
      case NotificationType.promotional:
        return Icons.local_offer;
    }
  }

  Color get color {
    switch (this) {
      case NotificationType.appointmentReminder:
        return const Color(0xFF0284C7);
      case NotificationType.hearingDate:
        return const Color(0xFF7C3AED);
      case NotificationType.caseUpdate:
        return const Color(0xFF059669);
      case NotificationType.newMessage:
        return const Color(0xFF075E3B);
      case NotificationType.paymentReceipt:
        return const Color(0xFFD97706);
      case NotificationType.documentStatus:
        return const Color(0xFF0284C7);
      case NotificationType.hireRequest:
        return const Color(0xFF7C3AED);
      case NotificationType.appointmentRequest:
        return const Color(0xFF0284C7);
      case NotificationType.reviewRequest:
        return const Color(0xFFF97316);
      case NotificationType.system:
        return const Color(0xFF64748B);
      case NotificationType.promotional:
        return const Color(0xFFDB2777);
    }
  }
}