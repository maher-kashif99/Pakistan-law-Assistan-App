// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'case.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Case _$CaseFromJson(Map<String, dynamic> json) {
  return _Case.fromJson(json);
}

/// @nodoc
mixin _$Case {
  String get id => throw _privateConstructorUsedError;
  String get caseNumber => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  CaseType get type => throw _privateConstructorUsedError;
  CaseStatus get status => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String? get lawyerId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  Lawyer? get lawyer => throw _privateConstructorUsedError;
  String? get court => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get opposingParty => throw _privateConstructorUsedError;
  DateTime? get filingDate => throw _privateConstructorUsedError;
  DateTime? get nextHearingDate => throw _privateConstructorUsedError;
  DateTime? get closedDate => throw _privateConstructorUsedError;
  PriorityLevel? get priority => throw _privateConstructorUsedError;
  List<CaseDocument>? get documents => throw _privateConstructorUsedError;
  List<CaseHearing>? get hearings => throw _privateConstructorUsedError;
  List<CaseNote>? get notes => throw _privateConstructorUsedError;
  List<CaseTask>? get tasks => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Case to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Case
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaseCopyWith<Case> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaseCopyWith<$Res> {
  factory $CaseCopyWith(Case value, $Res Function(Case) then) =
      _$CaseCopyWithImpl<$Res, Case>;
  @useResult
  $Res call({
    String id,
    String caseNumber,
    String title,
    CaseType type,
    CaseStatus status,
    String clientId,
    String? lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    String? court,
    String? city,
    String? description,
    String? opposingParty,
    DateTime? filingDate,
    DateTime? nextHearingDate,
    DateTime? closedDate,
    PriorityLevel? priority,
    List<CaseDocument>? documents,
    List<CaseHearing>? hearings,
    List<CaseNote>? notes,
    List<CaseTask>? tasks,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  $LawyerCopyWith<$Res>? get lawyer;
}

/// @nodoc
class _$CaseCopyWithImpl<$Res, $Val extends Case>
    implements $CaseCopyWith<$Res> {
  _$CaseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Case
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseNumber = null,
    Object? title = null,
    Object? type = null,
    Object? status = null,
    Object? clientId = null,
    Object? lawyerId = freezed,
    Object? lawyer = freezed,
    Object? court = freezed,
    Object? city = freezed,
    Object? description = freezed,
    Object? opposingParty = freezed,
    Object? filingDate = freezed,
    Object? nextHearingDate = freezed,
    Object? closedDate = freezed,
    Object? priority = freezed,
    Object? documents = freezed,
    Object? hearings = freezed,
    Object? notes = freezed,
    Object? tasks = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            caseNumber: null == caseNumber
                ? _value.caseNumber
                : caseNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as CaseType,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as CaseStatus,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            lawyerId: freezed == lawyerId
                ? _value.lawyerId
                : lawyerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            lawyer: freezed == lawyer
                ? _value.lawyer
                : lawyer // ignore: cast_nullable_to_non_nullable
                      as Lawyer?,
            court: freezed == court
                ? _value.court
                : court // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            opposingParty: freezed == opposingParty
                ? _value.opposingParty
                : opposingParty // ignore: cast_nullable_to_non_nullable
                      as String?,
            filingDate: freezed == filingDate
                ? _value.filingDate
                : filingDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            nextHearingDate: freezed == nextHearingDate
                ? _value.nextHearingDate
                : nextHearingDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            closedDate: freezed == closedDate
                ? _value.closedDate
                : closedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            priority: freezed == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as PriorityLevel?,
            documents: freezed == documents
                ? _value.documents
                : documents // ignore: cast_nullable_to_non_nullable
                      as List<CaseDocument>?,
            hearings: freezed == hearings
                ? _value.hearings
                : hearings // ignore: cast_nullable_to_non_nullable
                      as List<CaseHearing>?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as List<CaseNote>?,
            tasks: freezed == tasks
                ? _value.tasks
                : tasks // ignore: cast_nullable_to_non_nullable
                      as List<CaseTask>?,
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

  /// Create a copy of Case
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
abstract class _$$CaseImplCopyWith<$Res> implements $CaseCopyWith<$Res> {
  factory _$$CaseImplCopyWith(
    _$CaseImpl value,
    $Res Function(_$CaseImpl) then,
  ) = __$$CaseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String caseNumber,
    String title,
    CaseType type,
    CaseStatus status,
    String clientId,
    String? lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    String? court,
    String? city,
    String? description,
    String? opposingParty,
    DateTime? filingDate,
    DateTime? nextHearingDate,
    DateTime? closedDate,
    PriorityLevel? priority,
    List<CaseDocument>? documents,
    List<CaseHearing>? hearings,
    List<CaseNote>? notes,
    List<CaseTask>? tasks,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  @override
  $LawyerCopyWith<$Res>? get lawyer;
}

/// @nodoc
class __$$CaseImplCopyWithImpl<$Res>
    extends _$CaseCopyWithImpl<$Res, _$CaseImpl>
    implements _$$CaseImplCopyWith<$Res> {
  __$$CaseImplCopyWithImpl(_$CaseImpl _value, $Res Function(_$CaseImpl) _then)
    : super(_value, _then);

  /// Create a copy of Case
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseNumber = null,
    Object? title = null,
    Object? type = null,
    Object? status = null,
    Object? clientId = null,
    Object? lawyerId = freezed,
    Object? lawyer = freezed,
    Object? court = freezed,
    Object? city = freezed,
    Object? description = freezed,
    Object? opposingParty = freezed,
    Object? filingDate = freezed,
    Object? nextHearingDate = freezed,
    Object? closedDate = freezed,
    Object? priority = freezed,
    Object? documents = freezed,
    Object? hearings = freezed,
    Object? notes = freezed,
    Object? tasks = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CaseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        caseNumber: null == caseNumber
            ? _value.caseNumber
            : caseNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as CaseType,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as CaseStatus,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        lawyerId: freezed == lawyerId
            ? _value.lawyerId
            : lawyerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lawyer: freezed == lawyer
            ? _value.lawyer
            : lawyer // ignore: cast_nullable_to_non_nullable
                  as Lawyer?,
        court: freezed == court
            ? _value.court
            : court // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        opposingParty: freezed == opposingParty
            ? _value.opposingParty
            : opposingParty // ignore: cast_nullable_to_non_nullable
                  as String?,
        filingDate: freezed == filingDate
            ? _value.filingDate
            : filingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextHearingDate: freezed == nextHearingDate
            ? _value.nextHearingDate
            : nextHearingDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        closedDate: freezed == closedDate
            ? _value.closedDate
            : closedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        priority: freezed == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as PriorityLevel?,
        documents: freezed == documents
            ? _value._documents
            : documents // ignore: cast_nullable_to_non_nullable
                  as List<CaseDocument>?,
        hearings: freezed == hearings
            ? _value._hearings
            : hearings // ignore: cast_nullable_to_non_nullable
                  as List<CaseHearing>?,
        notes: freezed == notes
            ? _value._notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as List<CaseNote>?,
        tasks: freezed == tasks
            ? _value._tasks
            : tasks // ignore: cast_nullable_to_non_nullable
                  as List<CaseTask>?,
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
class _$CaseImpl implements _Case {
  const _$CaseImpl({
    required this.id,
    required this.caseNumber,
    required this.title,
    required this.type,
    required this.status,
    required this.clientId,
    this.lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) this.lawyer,
    this.court,
    this.city,
    this.description,
    this.opposingParty,
    this.filingDate,
    this.nextHearingDate,
    this.closedDate,
    this.priority,
    final List<CaseDocument>? documents,
    final List<CaseHearing>? hearings,
    final List<CaseNote>? notes,
    final List<CaseTask>? tasks,
    this.createdAt,
    this.updatedAt,
  }) : _documents = documents,
       _hearings = hearings,
       _notes = notes,
       _tasks = tasks;

  factory _$CaseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseImplFromJson(json);

  @override
  final String id;
  @override
  final String caseNumber;
  @override
  final String title;
  @override
  final CaseType type;
  @override
  final CaseStatus status;
  @override
  final String clientId;
  @override
  final String? lawyerId;
  @override
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  final Lawyer? lawyer;
  @override
  final String? court;
  @override
  final String? city;
  @override
  final String? description;
  @override
  final String? opposingParty;
  @override
  final DateTime? filingDate;
  @override
  final DateTime? nextHearingDate;
  @override
  final DateTime? closedDate;
  @override
  final PriorityLevel? priority;
  final List<CaseDocument>? _documents;
  @override
  List<CaseDocument>? get documents {
    final value = _documents;
    if (value == null) return null;
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CaseHearing>? _hearings;
  @override
  List<CaseHearing>? get hearings {
    final value = _hearings;
    if (value == null) return null;
    if (_hearings is EqualUnmodifiableListView) return _hearings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CaseNote>? _notes;
  @override
  List<CaseNote>? get notes {
    final value = _notes;
    if (value == null) return null;
    if (_notes is EqualUnmodifiableListView) return _notes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CaseTask>? _tasks;
  @override
  List<CaseTask>? get tasks {
    final value = _tasks;
    if (value == null) return null;
    if (_tasks is EqualUnmodifiableListView) return _tasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Case(id: $id, caseNumber: $caseNumber, title: $title, type: $type, status: $status, clientId: $clientId, lawyerId: $lawyerId, lawyer: $lawyer, court: $court, city: $city, description: $description, opposingParty: $opposingParty, filingDate: $filingDate, nextHearingDate: $nextHearingDate, closedDate: $closedDate, priority: $priority, documents: $documents, hearings: $hearings, notes: $notes, tasks: $tasks, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseNumber, caseNumber) ||
                other.caseNumber == caseNumber) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.lawyerId, lawyerId) ||
                other.lawyerId == lawyerId) &&
            (identical(other.lawyer, lawyer) || other.lawyer == lawyer) &&
            (identical(other.court, court) || other.court == court) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.opposingParty, opposingParty) ||
                other.opposingParty == opposingParty) &&
            (identical(other.filingDate, filingDate) ||
                other.filingDate == filingDate) &&
            (identical(other.nextHearingDate, nextHearingDate) ||
                other.nextHearingDate == nextHearingDate) &&
            (identical(other.closedDate, closedDate) ||
                other.closedDate == closedDate) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            const DeepCollectionEquality().equals(
              other._documents,
              _documents,
            ) &&
            const DeepCollectionEquality().equals(other._hearings, _hearings) &&
            const DeepCollectionEquality().equals(other._notes, _notes) &&
            const DeepCollectionEquality().equals(other._tasks, _tasks) &&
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
    caseNumber,
    title,
    type,
    status,
    clientId,
    lawyerId,
    lawyer,
    court,
    city,
    description,
    opposingParty,
    filingDate,
    nextHearingDate,
    closedDate,
    priority,
    const DeepCollectionEquality().hash(_documents),
    const DeepCollectionEquality().hash(_hearings),
    const DeepCollectionEquality().hash(_notes),
    const DeepCollectionEquality().hash(_tasks),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of Case
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseImplCopyWith<_$CaseImpl> get copyWith =>
      __$$CaseImplCopyWithImpl<_$CaseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseImplToJson(this);
  }
}

abstract class _Case implements Case {
  const factory _Case({
    required final String id,
    required final String caseNumber,
    required final String title,
    required final CaseType type,
    required final CaseStatus status,
    required final String clientId,
    final String? lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
    final Lawyer? lawyer,
    final String? court,
    final String? city,
    final String? description,
    final String? opposingParty,
    final DateTime? filingDate,
    final DateTime? nextHearingDate,
    final DateTime? closedDate,
    final PriorityLevel? priority,
    final List<CaseDocument>? documents,
    final List<CaseHearing>? hearings,
    final List<CaseNote>? notes,
    final List<CaseTask>? tasks,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$CaseImpl;

  factory _Case.fromJson(Map<String, dynamic> json) = _$CaseImpl.fromJson;

  @override
  String get id;
  @override
  String get caseNumber;
  @override
  String get title;
  @override
  CaseType get type;
  @override
  CaseStatus get status;
  @override
  String get clientId;
  @override
  String? get lawyerId;
  @override
  @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson)
  Lawyer? get lawyer;
  @override
  String? get court;
  @override
  String? get city;
  @override
  String? get description;
  @override
  String? get opposingParty;
  @override
  DateTime? get filingDate;
  @override
  DateTime? get nextHearingDate;
  @override
  DateTime? get closedDate;
  @override
  PriorityLevel? get priority;
  @override
  List<CaseDocument>? get documents;
  @override
  List<CaseHearing>? get hearings;
  @override
  List<CaseNote>? get notes;
  @override
  List<CaseTask>? get tasks;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Case
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseImplCopyWith<_$CaseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CaseDocument _$CaseDocumentFromJson(Map<String, dynamic> json) {
  return _CaseDocument.fromJson(json);
}

/// @nodoc
mixin _$CaseDocument {
  String get id => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get fileUrl => throw _privateConstructorUsedError;
  DocumentType get type => throw _privateConstructorUsedError;
  String get uploadedBy => throw _privateConstructorUsedError;
  DateTime get uploadedAt => throw _privateConstructorUsedError;
  int get fileSize => throw _privateConstructorUsedError;
  String? get mimeType => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;

  /// Serializes this CaseDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CaseDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaseDocumentCopyWith<CaseDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaseDocumentCopyWith<$Res> {
  factory $CaseDocumentCopyWith(
    CaseDocument value,
    $Res Function(CaseDocument) then,
  ) = _$CaseDocumentCopyWithImpl<$Res, CaseDocument>;
  @useResult
  $Res call({
    String id,
    String caseId,
    String name,
    String fileUrl,
    DocumentType type,
    String uploadedBy,
    DateTime uploadedAt,
    int fileSize,
    String? mimeType,
    String? description,
    List<String>? tags,
  });
}

/// @nodoc
class _$CaseDocumentCopyWithImpl<$Res, $Val extends CaseDocument>
    implements $CaseDocumentCopyWith<$Res> {
  _$CaseDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CaseDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? name = null,
    Object? fileUrl = null,
    Object? type = null,
    Object? uploadedBy = null,
    Object? uploadedAt = null,
    Object? fileSize = null,
    Object? mimeType = freezed,
    Object? description = freezed,
    Object? tags = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            caseId: null == caseId
                ? _value.caseId
                : caseId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            fileUrl: null == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as DocumentType,
            uploadedBy: null == uploadedBy
                ? _value.uploadedBy
                : uploadedBy // ignore: cast_nullable_to_non_nullable
                      as String,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            fileSize: null == fileSize
                ? _value.fileSize
                : fileSize // ignore: cast_nullable_to_non_nullable
                      as int,
            mimeType: freezed == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: freezed == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CaseDocumentImplCopyWith<$Res>
    implements $CaseDocumentCopyWith<$Res> {
  factory _$$CaseDocumentImplCopyWith(
    _$CaseDocumentImpl value,
    $Res Function(_$CaseDocumentImpl) then,
  ) = __$$CaseDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String caseId,
    String name,
    String fileUrl,
    DocumentType type,
    String uploadedBy,
    DateTime uploadedAt,
    int fileSize,
    String? mimeType,
    String? description,
    List<String>? tags,
  });
}

/// @nodoc
class __$$CaseDocumentImplCopyWithImpl<$Res>
    extends _$CaseDocumentCopyWithImpl<$Res, _$CaseDocumentImpl>
    implements _$$CaseDocumentImplCopyWith<$Res> {
  __$$CaseDocumentImplCopyWithImpl(
    _$CaseDocumentImpl _value,
    $Res Function(_$CaseDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CaseDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? name = null,
    Object? fileUrl = null,
    Object? type = null,
    Object? uploadedBy = null,
    Object? uploadedAt = null,
    Object? fileSize = null,
    Object? mimeType = freezed,
    Object? description = freezed,
    Object? tags = freezed,
  }) {
    return _then(
      _$CaseDocumentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        caseId: null == caseId
            ? _value.caseId
            : caseId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        fileUrl: null == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as DocumentType,
        uploadedBy: null == uploadedBy
            ? _value.uploadedBy
            : uploadedBy // ignore: cast_nullable_to_non_nullable
                  as String,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        fileSize: null == fileSize
            ? _value.fileSize
            : fileSize // ignore: cast_nullable_to_non_nullable
                  as int,
        mimeType: freezed == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: freezed == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CaseDocumentImpl implements _CaseDocument {
  const _$CaseDocumentImpl({
    required this.id,
    required this.caseId,
    required this.name,
    required this.fileUrl,
    required this.type,
    required this.uploadedBy,
    required this.uploadedAt,
    required this.fileSize,
    this.mimeType,
    this.description,
    final List<String>? tags,
  }) : _tags = tags;

  factory _$CaseDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseDocumentImplFromJson(json);

  @override
  final String id;
  @override
  final String caseId;
  @override
  final String name;
  @override
  final String fileUrl;
  @override
  final DocumentType type;
  @override
  final String uploadedBy;
  @override
  final DateTime uploadedAt;
  @override
  final int fileSize;
  @override
  final String? mimeType;
  @override
  final String? description;
  final List<String>? _tags;
  @override
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CaseDocument(id: $id, caseId: $caseId, name: $name, fileUrl: $fileUrl, type: $type, uploadedBy: $uploadedBy, uploadedAt: $uploadedAt, fileSize: $fileSize, mimeType: $mimeType, description: $description, tags: $tags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseDocumentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.uploadedBy, uploadedBy) ||
                other.uploadedBy == uploadedBy) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._tags, _tags));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    caseId,
    name,
    fileUrl,
    type,
    uploadedBy,
    uploadedAt,
    fileSize,
    mimeType,
    description,
    const DeepCollectionEquality().hash(_tags),
  );

  /// Create a copy of CaseDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseDocumentImplCopyWith<_$CaseDocumentImpl> get copyWith =>
      __$$CaseDocumentImplCopyWithImpl<_$CaseDocumentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseDocumentImplToJson(this);
  }
}

abstract class _CaseDocument implements CaseDocument {
  const factory _CaseDocument({
    required final String id,
    required final String caseId,
    required final String name,
    required final String fileUrl,
    required final DocumentType type,
    required final String uploadedBy,
    required final DateTime uploadedAt,
    required final int fileSize,
    final String? mimeType,
    final String? description,
    final List<String>? tags,
  }) = _$CaseDocumentImpl;

  factory _CaseDocument.fromJson(Map<String, dynamic> json) =
      _$CaseDocumentImpl.fromJson;

  @override
  String get id;
  @override
  String get caseId;
  @override
  String get name;
  @override
  String get fileUrl;
  @override
  DocumentType get type;
  @override
  String get uploadedBy;
  @override
  DateTime get uploadedAt;
  @override
  int get fileSize;
  @override
  String? get mimeType;
  @override
  String? get description;
  @override
  List<String>? get tags;

  /// Create a copy of CaseDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseDocumentImplCopyWith<_$CaseDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CaseHearing _$CaseHearingFromJson(Map<String, dynamic> json) {
  return _CaseHearing.fromJson(json);
}

/// @nodoc
mixin _$CaseHearing {
  String get id => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get court => throw _privateConstructorUsedError;
  String get judge => throw _privateConstructorUsedError;
  String? get outcome => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  HearingStatus? get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this CaseHearing to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CaseHearing
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaseHearingCopyWith<CaseHearing> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaseHearingCopyWith<$Res> {
  factory $CaseHearingCopyWith(
    CaseHearing value,
    $Res Function(CaseHearing) then,
  ) = _$CaseHearingCopyWithImpl<$Res, CaseHearing>;
  @useResult
  $Res call({
    String id,
    String caseId,
    DateTime date,
    String court,
    String judge,
    String? outcome,
    String? notes,
    HearingStatus? status,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$CaseHearingCopyWithImpl<$Res, $Val extends CaseHearing>
    implements $CaseHearingCopyWith<$Res> {
  _$CaseHearingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CaseHearing
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? date = null,
    Object? court = null,
    Object? judge = null,
    Object? outcome = freezed,
    Object? notes = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            caseId: null == caseId
                ? _value.caseId
                : caseId // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            court: null == court
                ? _value.court
                : court // ignore: cast_nullable_to_non_nullable
                      as String,
            judge: null == judge
                ? _value.judge
                : judge // ignore: cast_nullable_to_non_nullable
                      as String,
            outcome: freezed == outcome
                ? _value.outcome
                : outcome // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as HearingStatus?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CaseHearingImplCopyWith<$Res>
    implements $CaseHearingCopyWith<$Res> {
  factory _$$CaseHearingImplCopyWith(
    _$CaseHearingImpl value,
    $Res Function(_$CaseHearingImpl) then,
  ) = __$$CaseHearingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String caseId,
    DateTime date,
    String court,
    String judge,
    String? outcome,
    String? notes,
    HearingStatus? status,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$CaseHearingImplCopyWithImpl<$Res>
    extends _$CaseHearingCopyWithImpl<$Res, _$CaseHearingImpl>
    implements _$$CaseHearingImplCopyWith<$Res> {
  __$$CaseHearingImplCopyWithImpl(
    _$CaseHearingImpl _value,
    $Res Function(_$CaseHearingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CaseHearing
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? date = null,
    Object? court = null,
    Object? judge = null,
    Object? outcome = freezed,
    Object? notes = freezed,
    Object? status = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$CaseHearingImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        caseId: null == caseId
            ? _value.caseId
            : caseId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        court: null == court
            ? _value.court
            : court // ignore: cast_nullable_to_non_nullable
                  as String,
        judge: null == judge
            ? _value.judge
            : judge // ignore: cast_nullable_to_non_nullable
                  as String,
        outcome: freezed == outcome
            ? _value.outcome
            : outcome // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as HearingStatus?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CaseHearingImpl implements _CaseHearing {
  const _$CaseHearingImpl({
    required this.id,
    required this.caseId,
    required this.date,
    required this.court,
    required this.judge,
    this.outcome,
    this.notes,
    this.status,
    this.createdAt,
  });

  factory _$CaseHearingImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseHearingImplFromJson(json);

  @override
  final String id;
  @override
  final String caseId;
  @override
  final DateTime date;
  @override
  final String court;
  @override
  final String judge;
  @override
  final String? outcome;
  @override
  final String? notes;
  @override
  final HearingStatus? status;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'CaseHearing(id: $id, caseId: $caseId, date: $date, court: $court, judge: $judge, outcome: $outcome, notes: $notes, status: $status, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseHearingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.court, court) || other.court == court) &&
            (identical(other.judge, judge) || other.judge == judge) &&
            (identical(other.outcome, outcome) || other.outcome == outcome) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    caseId,
    date,
    court,
    judge,
    outcome,
    notes,
    status,
    createdAt,
  );

  /// Create a copy of CaseHearing
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseHearingImplCopyWith<_$CaseHearingImpl> get copyWith =>
      __$$CaseHearingImplCopyWithImpl<_$CaseHearingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseHearingImplToJson(this);
  }
}

abstract class _CaseHearing implements CaseHearing {
  const factory _CaseHearing({
    required final String id,
    required final String caseId,
    required final DateTime date,
    required final String court,
    required final String judge,
    final String? outcome,
    final String? notes,
    final HearingStatus? status,
    final DateTime? createdAt,
  }) = _$CaseHearingImpl;

  factory _CaseHearing.fromJson(Map<String, dynamic> json) =
      _$CaseHearingImpl.fromJson;

  @override
  String get id;
  @override
  String get caseId;
  @override
  DateTime get date;
  @override
  String get court;
  @override
  String get judge;
  @override
  String? get outcome;
  @override
  String? get notes;
  @override
  HearingStatus? get status;
  @override
  DateTime? get createdAt;

  /// Create a copy of CaseHearing
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseHearingImplCopyWith<_$CaseHearingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CaseNote _$CaseNoteFromJson(Map<String, dynamic> json) {
  return _CaseNote.fromJson(json);
}

/// @nodoc
mixin _$CaseNote {
  String get id => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  String get authorId => throw _privateConstructorUsedError;
  String get authorName => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this CaseNote to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CaseNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaseNoteCopyWith<CaseNote> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaseNoteCopyWith<$Res> {
  factory $CaseNoteCopyWith(CaseNote value, $Res Function(CaseNote) then) =
      _$CaseNoteCopyWithImpl<$Res, CaseNote>;
  @useResult
  $Res call({
    String id,
    String caseId,
    String authorId,
    String authorName,
    String content,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$CaseNoteCopyWithImpl<$Res, $Val extends CaseNote>
    implements $CaseNoteCopyWith<$Res> {
  _$CaseNoteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CaseNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? authorId = null,
    Object? authorName = null,
    Object? content = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            caseId: null == caseId
                ? _value.caseId
                : caseId // ignore: cast_nullable_to_non_nullable
                      as String,
            authorId: null == authorId
                ? _value.authorId
                : authorId // ignore: cast_nullable_to_non_nullable
                      as String,
            authorName: null == authorName
                ? _value.authorName
                : authorName // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CaseNoteImplCopyWith<$Res>
    implements $CaseNoteCopyWith<$Res> {
  factory _$$CaseNoteImplCopyWith(
    _$CaseNoteImpl value,
    $Res Function(_$CaseNoteImpl) then,
  ) = __$$CaseNoteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String caseId,
    String authorId,
    String authorName,
    String content,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$CaseNoteImplCopyWithImpl<$Res>
    extends _$CaseNoteCopyWithImpl<$Res, _$CaseNoteImpl>
    implements _$$CaseNoteImplCopyWith<$Res> {
  __$$CaseNoteImplCopyWithImpl(
    _$CaseNoteImpl _value,
    $Res Function(_$CaseNoteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CaseNote
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? authorId = null,
    Object? authorName = null,
    Object? content = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$CaseNoteImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        caseId: null == caseId
            ? _value.caseId
            : caseId // ignore: cast_nullable_to_non_nullable
                  as String,
        authorId: null == authorId
            ? _value.authorId
            : authorId // ignore: cast_nullable_to_non_nullable
                  as String,
        authorName: null == authorName
            ? _value.authorName
            : authorName // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CaseNoteImpl implements _CaseNote {
  const _$CaseNoteImpl({
    required this.id,
    required this.caseId,
    required this.authorId,
    required this.authorName,
    required this.content,
    this.createdAt,
  });

  factory _$CaseNoteImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseNoteImplFromJson(json);

  @override
  final String id;
  @override
  final String caseId;
  @override
  final String authorId;
  @override
  final String authorName;
  @override
  final String content;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'CaseNote(id: $id, caseId: $caseId, authorId: $authorId, authorName: $authorName, content: $content, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseNoteImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.authorId, authorId) ||
                other.authorId == authorId) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    caseId,
    authorId,
    authorName,
    content,
    createdAt,
  );

  /// Create a copy of CaseNote
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseNoteImplCopyWith<_$CaseNoteImpl> get copyWith =>
      __$$CaseNoteImplCopyWithImpl<_$CaseNoteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseNoteImplToJson(this);
  }
}

abstract class _CaseNote implements CaseNote {
  const factory _CaseNote({
    required final String id,
    required final String caseId,
    required final String authorId,
    required final String authorName,
    required final String content,
    final DateTime? createdAt,
  }) = _$CaseNoteImpl;

  factory _CaseNote.fromJson(Map<String, dynamic> json) =
      _$CaseNoteImpl.fromJson;

  @override
  String get id;
  @override
  String get caseId;
  @override
  String get authorId;
  @override
  String get authorName;
  @override
  String get content;
  @override
  DateTime? get createdAt;

  /// Create a copy of CaseNote
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseNoteImplCopyWith<_$CaseNoteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CaseTask _$CaseTaskFromJson(Map<String, dynamic> json) {
  return _CaseTask.fromJson(json);
}

/// @nodoc
mixin _$CaseTask {
  String get id => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  String? get assignedTo => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this CaseTask to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CaseTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CaseTaskCopyWith<CaseTask> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CaseTaskCopyWith<$Res> {
  factory $CaseTaskCopyWith(CaseTask value, $Res Function(CaseTask) then) =
      _$CaseTaskCopyWithImpl<$Res, CaseTask>;
  @useResult
  $Res call({
    String id,
    String caseId,
    String title,
    String? description,
    TaskStatus status,
    String? assignedTo,
    DateTime? dueDate,
    DateTime? completedAt,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$CaseTaskCopyWithImpl<$Res, $Val extends CaseTask>
    implements $CaseTaskCopyWith<$Res> {
  _$CaseTaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CaseTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? title = null,
    Object? description = freezed,
    Object? status = null,
    Object? assignedTo = freezed,
    Object? dueDate = freezed,
    Object? completedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            caseId: null == caseId
                ? _value.caseId
                : caseId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as TaskStatus,
            assignedTo: freezed == assignedTo
                ? _value.assignedTo
                : assignedTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            completedAt: freezed == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CaseTaskImplCopyWith<$Res>
    implements $CaseTaskCopyWith<$Res> {
  factory _$$CaseTaskImplCopyWith(
    _$CaseTaskImpl value,
    $Res Function(_$CaseTaskImpl) then,
  ) = __$$CaseTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String caseId,
    String title,
    String? description,
    TaskStatus status,
    String? assignedTo,
    DateTime? dueDate,
    DateTime? completedAt,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$CaseTaskImplCopyWithImpl<$Res>
    extends _$CaseTaskCopyWithImpl<$Res, _$CaseTaskImpl>
    implements _$$CaseTaskImplCopyWith<$Res> {
  __$$CaseTaskImplCopyWithImpl(
    _$CaseTaskImpl _value,
    $Res Function(_$CaseTaskImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CaseTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? title = null,
    Object? description = freezed,
    Object? status = null,
    Object? assignedTo = freezed,
    Object? dueDate = freezed,
    Object? completedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$CaseTaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        caseId: null == caseId
            ? _value.caseId
            : caseId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TaskStatus,
        assignedTo: freezed == assignedTo
            ? _value.assignedTo
            : assignedTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        completedAt: freezed == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CaseTaskImpl implements _CaseTask {
  const _$CaseTaskImpl({
    required this.id,
    required this.caseId,
    required this.title,
    this.description,
    required this.status,
    this.assignedTo,
    this.dueDate,
    this.completedAt,
    this.createdAt,
  });

  factory _$CaseTaskImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseTaskImplFromJson(json);

  @override
  final String id;
  @override
  final String caseId;
  @override
  final String title;
  @override
  final String? description;
  @override
  final TaskStatus status;
  @override
  final String? assignedTo;
  @override
  final DateTime? dueDate;
  @override
  final DateTime? completedAt;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'CaseTask(id: $id, caseId: $caseId, title: $title, description: $description, status: $status, assignedTo: $assignedTo, dueDate: $dueDate, completedAt: $completedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseTaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.assignedTo, assignedTo) ||
                other.assignedTo == assignedTo) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    caseId,
    title,
    description,
    status,
    assignedTo,
    dueDate,
    completedAt,
    createdAt,
  );

  /// Create a copy of CaseTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseTaskImplCopyWith<_$CaseTaskImpl> get copyWith =>
      __$$CaseTaskImplCopyWithImpl<_$CaseTaskImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseTaskImplToJson(this);
  }
}

abstract class _CaseTask implements CaseTask {
  const factory _CaseTask({
    required final String id,
    required final String caseId,
    required final String title,
    final String? description,
    required final TaskStatus status,
    final String? assignedTo,
    final DateTime? dueDate,
    final DateTime? completedAt,
    final DateTime? createdAt,
  }) = _$CaseTaskImpl;

  factory _CaseTask.fromJson(Map<String, dynamic> json) =
      _$CaseTaskImpl.fromJson;

  @override
  String get id;
  @override
  String get caseId;
  @override
  String get title;
  @override
  String? get description;
  @override
  TaskStatus get status;
  @override
  String? get assignedTo;
  @override
  DateTime? get dueDate;
  @override
  DateTime? get completedAt;
  @override
  DateTime? get createdAt;

  /// Create a copy of CaseTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseTaskImplCopyWith<_$CaseTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
