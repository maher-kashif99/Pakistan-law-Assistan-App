// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppointmentImpl _$$AppointmentImplFromJson(Map<String, dynamic> json) =>
    _$AppointmentImpl(
      id: json['id'] as String,
      clientId: json['clientId'] as String,
      lawyerId: json['lawyerId'] as String,
      lawyer: _lawyerFromJson(json['lawyer'] as Map<String, dynamic>?),
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      duration: Duration(microseconds: (json['duration'] as num).toInt()),
      type: $enumDecode(_$AppointmentTypeEnumMap, json['type']),
      status: $enumDecode(_$AppointmentStatusEnumMap, json['status']),
      subject: json['subject'] as String?,
      notes: json['notes'] as String?,
      meetingLink: json['meetingLink'] as String?,
      location: json['location'] as String?,
      fee: (json['fee'] as num?)?.toDouble(),
      paymentId: json['paymentId'] as String?,
      paymentStatus: $enumDecodeNullable(
        _$PaymentStatusEnumMap,
        json['paymentStatus'],
      ),
      caseId: json['caseId'] as String?,
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      cancellationReason: json['cancellationReason'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AppointmentImplToJson(_$AppointmentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientId': instance.clientId,
      'lawyerId': instance.lawyerId,
      'lawyer': _lawyerToJson(instance.lawyer),
      'scheduledAt': instance.scheduledAt.toIso8601String(),
      'duration': instance.duration.inMicroseconds,
      'type': _$AppointmentTypeEnumMap[instance.type]!,
      'status': _$AppointmentStatusEnumMap[instance.status]!,
      'subject': instance.subject,
      'notes': instance.notes,
      'meetingLink': instance.meetingLink,
      'location': instance.location,
      'fee': instance.fee,
      'paymentId': instance.paymentId,
      'paymentStatus': _$PaymentStatusEnumMap[instance.paymentStatus],
      'caseId': instance.caseId,
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'cancellationReason': instance.cancellationReason,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$AppointmentTypeEnumMap = {
  AppointmentType.officeVisit: 'office_visit',
  AppointmentType.phoneCall: 'phone_call',
  AppointmentType.videoCall: 'video_call',
};

const _$AppointmentStatusEnumMap = {
  AppointmentStatus.pending: 'pending',
  AppointmentStatus.confirmed: 'confirmed',
  AppointmentStatus.rescheduled: 'rescheduled',
  AppointmentStatus.cancelled: 'cancelled',
  AppointmentStatus.completed: 'completed',
  AppointmentStatus.noShow: 'no_show',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.paid: 'paid',
  PaymentStatus.failed: 'failed',
  PaymentStatus.refunded: 'refunded',
  PaymentStatus.partial: 'partial',
};
