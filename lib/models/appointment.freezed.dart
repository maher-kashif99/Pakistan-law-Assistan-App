// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appointment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Appointment _$AppointmentFromJson(Map<String, dynamic> json) {
  return _Appointment.fromJson(json);
}

/// @nodoc
mixin _$Appointment {
  String get id => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String get lawyerId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  Lawyer? get lawyer => throw _privateConstructorUsedError;
  DateTime get scheduledAt => throw _privateConstructorUsedError;
  Duration get duration => throw _privateConstructorUsedError;
  AppointmentType get type => throw _privateConstructorUsedError;
  AppointmentStatus get status => throw _privateConstructorUsedError;
  String? get subject => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get meetingLink => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  double? get fee => throw _privateConstructorUsedError;
  String? get paymentId => throw _privateConstructorUsedError;
  PaymentStatus? get paymentStatus => throw _privateConstructorUsedError;
  String? get caseId => throw _privateConstructorUsedError;
  DateTime? get confirmedAt => throw _privateConstructorUsedError;
  DateTime? get cancelledAt => throw _privateConstructorUsedError;
  String? get cancellationReason => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Appointment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AppointmentCopyWith<Appointment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AppointmentCopyWith<$Res> {
  factory $AppointmentCopyWith(
    Appointment value,
    $Res Function(Appointment) then,
  ) = _$AppointmentCopyWithImpl<$Res, Appointment>;
  @useResult
  $Res call({
    String id,
    String clientId,
    String lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    DateTime scheduledAt,
    Duration duration,
    AppointmentType type,
    AppointmentStatus status,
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
  });

  $LawyerCopyWith<$Res>? get lawyer;
}

/// @nodoc
class _$AppointmentCopyWithImpl<$Res, $Val extends Appointment>
    implements $AppointmentCopyWith<$Res> {
  _$AppointmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? lawyerId = null,
    Object? lawyer = freezed,
    Object? scheduledAt = null,
    Object? duration = null,
    Object? type = null,
    Object? status = null,
    Object? subject = freezed,
    Object? notes = freezed,
    Object? meetingLink = freezed,
    Object? location = freezed,
    Object? fee = freezed,
    Object? paymentId = freezed,
    Object? paymentStatus = freezed,
    Object? caseId = freezed,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            lawyerId: null == lawyerId
                ? _value.lawyerId
                : lawyerId // ignore: cast_nullable_to_non_nullable
                      as String,
            lawyer: freezed == lawyer
                ? _value.lawyer
                : lawyer // ignore: cast_nullable_to_non_nullable
                      as Lawyer?,
            scheduledAt: null == scheduledAt
                ? _value.scheduledAt
                : scheduledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            duration: null == duration
                ? _value.duration
                : duration // ignore: cast_nullable_to_non_nullable
                      as Duration,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as AppointmentType,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as AppointmentStatus,
            subject: freezed == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            meetingLink: freezed == meetingLink
                ? _value.meetingLink
                : meetingLink // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            fee: freezed == fee
                ? _value.fee
                : fee // ignore: cast_nullable_to_non_nullable
                      as double?,
            paymentId: freezed == paymentId
                ? _value.paymentId
                : paymentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentStatus: freezed == paymentStatus
                ? _value.paymentStatus
                : paymentStatus // ignore: cast_nullable_to_non_nullable
                      as PaymentStatus?,
            caseId: freezed == caseId
                ? _value.caseId
                : caseId // ignore: cast_nullable_to_non_nullable
                      as String?,
            confirmedAt: freezed == confirmedAt
                ? _value.confirmedAt
                : confirmedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cancelledAt: freezed == cancelledAt
                ? _value.cancelledAt
                : cancelledAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            cancellationReason: freezed == cancellationReason
                ? _value.cancellationReason
                : cancellationReason // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LawyerCopyWith<$Res>? get lawyer {
    if (_value.lawyer == null) {
      return null;
    }

    return $LawyerCopyWith<$Res>(_value.lawyer!, (value) {
      return _then(_value.copyWith(lawyer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AppointmentImplCopyWith<$Res>
    implements $AppointmentCopyWith<$Res> {
  factory _$$AppointmentImplCopyWith(
    _$AppointmentImpl value,
    $Res Function(_$AppointmentImpl) then,
  ) = __$$AppointmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String clientId,
    String lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    DateTime scheduledAt,
    Duration duration,
    AppointmentType type,
    AppointmentStatus status,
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
  });

  @override
  $LawyerCopyWith<$Res>? get lawyer;
}

/// @nodoc
class __$$AppointmentImplCopyWithImpl<$Res>
    extends _$AppointmentCopyWithImpl<$Res, _$AppointmentImpl>
    implements _$$AppointmentImplCopyWith<$Res> {
  __$$AppointmentImplCopyWithImpl(
    _$AppointmentImpl _value,
    $Res Function(_$AppointmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? clientId = null,
    Object? lawyerId = null,
    Object? lawyer = freezed,
    Object? scheduledAt = null,
    Object? duration = null,
    Object? type = null,
    Object? status = null,
    Object? subject = freezed,
    Object? notes = freezed,
    Object? meetingLink = freezed,
    Object? location = freezed,
    Object? fee = freezed,
    Object? paymentId = freezed,
    Object? paymentStatus = freezed,
    Object? caseId = freezed,
    Object? confirmedAt = freezed,
    Object? cancelledAt = freezed,
    Object? cancellationReason = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$AppointmentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        lawyerId: null == lawyerId
            ? _value.lawyerId
            : lawyerId // ignore: cast_nullable_to_non_nullable
                  as String,
        lawyer: freezed == lawyer
            ? _value.lawyer
            : lawyer // ignore: cast_nullable_to_non_nullable
                  as Lawyer?,
        scheduledAt: null == scheduledAt
            ? _value.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        duration: null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as AppointmentType,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as AppointmentStatus,
        subject: freezed == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingLink: freezed == meetingLink
            ? _value.meetingLink
            : meetingLink // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        fee: freezed == fee
            ? _value.fee
            : fee // ignore: cast_nullable_to_non_nullable
                  as double?,
        paymentId: freezed == paymentId
            ? _value.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentStatus: freezed == paymentStatus
            ? _value.paymentStatus
            : paymentStatus // ignore: cast_nullable_to_non_nullable
                  as PaymentStatus?,
        caseId: freezed == caseId
            ? _value.caseId
            : caseId // ignore: cast_nullable_to_non_nullable
                  as String?,
        confirmedAt: freezed == confirmedAt
            ? _value.confirmedAt
            : confirmedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancelledAt: freezed == cancelledAt
            ? _value.cancelledAt
            : cancelledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        cancellationReason: freezed == cancellationReason
            ? _value.cancellationReason
            : cancellationReason // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AppointmentImpl implements _Appointment {
  const _$AppointmentImpl({
    required this.id,
    required this.clientId,
    required this.lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) this.lawyer,
    required this.scheduledAt,
    required this.duration,
    required this.type,
    required this.status,
    this.subject,
    this.notes,
    this.meetingLink,
    this.location,
    this.fee,
    this.paymentId,
    this.paymentStatus,
    this.caseId,
    this.confirmedAt,
    this.cancelledAt,
    this.cancellationReason,
    this.createdAt,
    this.updatedAt,
  });

  factory _$AppointmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$AppointmentImplFromJson(json);

  @override
  final String id;
  @override
  final String clientId;
  @override
  final String lawyerId;
  @override
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  final Lawyer? lawyer;
  @override
  final DateTime scheduledAt;
  @override
  final Duration duration;
  @override
  final AppointmentType type;
  @override
  final AppointmentStatus status;
  @override
  final String? subject;
  @override
  final String? notes;
  @override
  final String? meetingLink;
  @override
  final String? location;
  @override
  final double? fee;
  @override
  final String? paymentId;
  @override
  final PaymentStatus? paymentStatus;
  @override
  final String? caseId;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime? cancelledAt;
  @override
  final String? cancellationReason;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Appointment(id: $id, clientId: $clientId, lawyerId: $lawyerId, lawyer: $lawyer, scheduledAt: $scheduledAt, duration: $duration, type: $type, status: $status, subject: $subject, notes: $notes, meetingLink: $meetingLink, location: $location, fee: $fee, paymentId: $paymentId, paymentStatus: $paymentStatus, caseId: $caseId, confirmedAt: $confirmedAt, cancelledAt: $cancelledAt, cancellationReason: $cancellationReason, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AppointmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.lawyerId, lawyerId) ||
                other.lawyerId == lawyerId) &&
            (identical(other.lawyer, lawyer) || other.lawyer == lawyer) &&
            (identical(other.scheduledAt, scheduledAt) ||
                other.scheduledAt == scheduledAt) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.meetingLink, meetingLink) ||
                other.meetingLink == meetingLink) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.fee, fee) || other.fee == fee) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
            (identical(other.cancelledAt, cancelledAt) ||
                other.cancelledAt == cancelledAt) &&
            (identical(other.cancellationReason, cancellationReason) ||
                other.cancellationReason == cancellationReason) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    clientId,
    lawyerId,
    lawyer,
    scheduledAt,
    duration,
    type,
    status,
    subject,
    notes,
    meetingLink,
    location,
    fee,
    paymentId,
    paymentStatus,
    caseId,
    confirmedAt,
    cancelledAt,
    cancellationReason,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AppointmentImplCopyWith<_$AppointmentImpl> get copyWith =>
      __$$AppointmentImplCopyWithImpl<_$AppointmentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AppointmentImplToJson(this);
  }
}

abstract class _Appointment implements Appointment {
  const factory _Appointment({
    required final String id,
    required final String clientId,
    required final String lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
    final Lawyer? lawyer,
    required final DateTime scheduledAt,
    required final Duration duration,
    required final AppointmentType type,
    required final AppointmentStatus status,
    final String? subject,
    final String? notes,
    final String? meetingLink,
    final String? location,
    final double? fee,
    final String? paymentId,
    final PaymentStatus? paymentStatus,
    final String? caseId,
    final DateTime? confirmedAt,
    final DateTime? cancelledAt,
    final String? cancellationReason,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$AppointmentImpl;

  factory _Appointment.fromJson(Map<String, dynamic> json) =
      _$AppointmentImpl.fromJson;

  @override
  String get id;
  @override
  String get clientId;
  @override
  String get lawyerId;
  @override
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  Lawyer? get lawyer;
  @override
  DateTime get scheduledAt;
  @override
  Duration get duration;
  @override
  AppointmentType get type;
  @override
  AppointmentStatus get status;
  @override
  String? get subject;
  @override
  String? get notes;
  @override
  String? get meetingLink;
  @override
  String? get location;
  @override
  double? get fee;
  @override
  String? get paymentId;
  @override
  PaymentStatus? get paymentStatus;
  @override
  String? get caseId;
  @override
  DateTime? get confirmedAt;
  @override
  DateTime? get cancelledAt;
  @override
  String? get cancellationReason;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Appointment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AppointmentImplCopyWith<_$AppointmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
