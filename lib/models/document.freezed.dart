// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LegalDocument _$LegalDocumentFromJson(Map<String, dynamic> json) {
  return _LegalDocument.fromJson(json);
}

/// @nodoc
mixin _$LegalDocument {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  DocumentTemplateType get type => throw _privateConstructorUsedError;
  DocumentStatus get status => throw _privateConstructorUsedError;
  Map<String, dynamic> get formData => throw _privateConstructorUsedError;
  String? get generatedContent => throw _privateConstructorUsedError;
  String? get fileUrl => throw _privateConstructorUsedError;
  String? get fileName => throw _privateConstructorUsedError;
  int? get fileSize => throw _privateConstructorUsedError;
  String? get language => throw _privateConstructorUsedError;
  String? get tone => throw _privateConstructorUsedError;
  List<DocumentClause>? get clauses => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get finalizedAt => throw _privateConstructorUsedError;

  /// Serializes this LegalDocument to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LegalDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LegalDocumentCopyWith<LegalDocument> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LegalDocumentCopyWith<$Res> {
  factory $LegalDocumentCopyWith(
    LegalDocument value,
    $Res Function(LegalDocument) then,
  ) = _$LegalDocumentCopyWithImpl<$Res, LegalDocument>;
  @useResult
  $Res call({
    String id,
    String userId,
    String title,
    DocumentTemplateType type,
    DocumentStatus status,
    Map<String, dynamic> formData,
    String? generatedContent,
    String? fileUrl,
    String? fileName,
    int? fileSize,
    String? language,
    String? tone,
    List<DocumentClause>? clauses,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? finalizedAt,
  });
}

/// @nodoc
class _$LegalDocumentCopyWithImpl<$Res, $Val extends LegalDocument>
    implements $LegalDocumentCopyWith<$Res> {
  _$LegalDocumentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LegalDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? type = null,
    Object? status = null,
    Object? formData = null,
    Object? generatedContent = freezed,
    Object? fileUrl = freezed,
    Object? fileName = freezed,
    Object? fileSize = freezed,
    Object? language = freezed,
    Object? tone = freezed,
    Object? clauses = freezed,
    Object? tags = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? finalizedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as DocumentTemplateType,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as DocumentStatus,
            formData: null == formData
                ? _value.formData
                : formData // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            generatedContent: freezed == generatedContent
                ? _value.generatedContent
                : generatedContent // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileUrl: freezed == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fileSize: freezed == fileSize
                ? _value.fileSize
                : fileSize // ignore: cast_nullable_to_non_nullable
                      as int?,
            language: freezed == language
                ? _value.language
                : language // ignore: cast_nullable_to_non_nullable
                      as String?,
            tone: freezed == tone
                ? _value.tone
                : tone // ignore: cast_nullable_to_non_nullable
                      as String?,
            clauses: freezed == clauses
                ? _value.clauses
                : clauses // ignore: cast_nullable_to_non_nullable
                      as List<DocumentClause>?,
            tags: freezed == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            finalizedAt: freezed == finalizedAt
                ? _value.finalizedAt
                : finalizedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LegalDocumentImplCopyWith<$Res>
    implements $LegalDocumentCopyWith<$Res> {
  factory _$$LegalDocumentImplCopyWith(
    _$LegalDocumentImpl value,
    $Res Function(_$LegalDocumentImpl) then,
  ) = __$$LegalDocumentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String title,
    DocumentTemplateType type,
    DocumentStatus status,
    Map<String, dynamic> formData,
    String? generatedContent,
    String? fileUrl,
    String? fileName,
    int? fileSize,
    String? language,
    String? tone,
    List<DocumentClause>? clauses,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? finalizedAt,
  });
}

/// @nodoc
class __$$LegalDocumentImplCopyWithImpl<$Res>
    extends _$LegalDocumentCopyWithImpl<$Res, _$LegalDocumentImpl>
    implements _$$LegalDocumentImplCopyWith<$Res> {
  __$$LegalDocumentImplCopyWithImpl(
    _$LegalDocumentImpl _value,
    $Res Function(_$LegalDocumentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LegalDocument
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? type = null,
    Object? status = null,
    Object? formData = null,
    Object? generatedContent = freezed,
    Object? fileUrl = freezed,
    Object? fileName = freezed,
    Object? fileSize = freezed,
    Object? language = freezed,
    Object? tone = freezed,
    Object? clauses = freezed,
    Object? tags = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? finalizedAt = freezed,
  }) {
    return _then(
      _$LegalDocumentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as DocumentTemplateType,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as DocumentStatus,
        formData: null == formData
            ? _value._formData
            : formData // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        generatedContent: freezed == generatedContent
            ? _value.generatedContent
            : generatedContent // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileUrl: freezed == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fileSize: freezed == fileSize
            ? _value.fileSize
            : fileSize // ignore: cast_nullable_to_non_nullable
                  as int?,
        language: freezed == language
            ? _value.language
            : language // ignore: cast_nullable_to_non_nullable
                  as String?,
        tone: freezed == tone
            ? _value.tone
            : tone // ignore: cast_nullable_to_non_nullable
                  as String?,
        clauses: freezed == clauses
            ? _value._clauses
            : clauses // ignore: cast_nullable_to_non_nullable
                  as List<DocumentClause>?,
        tags: freezed == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        finalizedAt: freezed == finalizedAt
            ? _value.finalizedAt
            : finalizedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LegalDocumentImpl implements _LegalDocument {
  const _$LegalDocumentImpl({
    required this.id,
    required this.userId,
    required this.title,
    required this.type,
    required this.status,
    required final Map<String, dynamic> formData,
    this.generatedContent,
    this.fileUrl,
    this.fileName,
    this.fileSize,
    this.language,
    this.tone,
    final List<DocumentClause>? clauses,
    final List<String>? tags,
    this.createdAt,
    this.updatedAt,
    this.finalizedAt,
  }) : _formData = formData,
       _clauses = clauses,
       _tags = tags;

  factory _$LegalDocumentImpl.fromJson(Map<String, dynamic> json) =>
      _$$LegalDocumentImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String title;
  @override
  final DocumentTemplateType type;
  @override
  final DocumentStatus status;
  final Map<String, dynamic> _formData;
  @override
  Map<String, dynamic> get formData {
    if (_formData is EqualUnmodifiableMapView) return _formData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_formData);
  }

  @override
  final String? generatedContent;
  @override
  final String? fileUrl;
  @override
  final String? fileName;
  @override
  final int? fileSize;
  @override
  final String? language;
  @override
  final String? tone;
  final List<DocumentClause>? _clauses;
  @override
  List<DocumentClause>? get clauses {
    final value = _clauses;
    if (value == null) return null;
    if (_clauses is EqualUnmodifiableListView) return _clauses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? finalizedAt;

  @override
  String toString() {
    return 'LegalDocument(id: $id, userId: $userId, title: $title, type: $type, status: $status, formData: $formData, generatedContent: $generatedContent, fileUrl: $fileUrl, fileName: $fileName, fileSize: $fileSize, language: $language, tone: $tone, clauses: $clauses, tags: $tags, createdAt: $createdAt, updatedAt: $updatedAt, finalizedAt: $finalizedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LegalDocumentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._formData, _formData) &&
            (identical(other.generatedContent, generatedContent) ||
                other.generatedContent == generatedContent) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.tone, tone) || other.tone == tone) &&
            const DeepCollectionEquality().equals(other._clauses, _clauses) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.finalizedAt, finalizedAt) ||
                other.finalizedAt == finalizedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    title,
    type,
    status,
    const DeepCollectionEquality().hash(_formData),
    generatedContent,
    fileUrl,
    fileName,
    fileSize,
    language,
    tone,
    const DeepCollectionEquality().hash(_clauses),
    const DeepCollectionEquality().hash(_tags),
    createdAt,
    updatedAt,
    finalizedAt,
  );

  /// Create a copy of LegalDocument
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LegalDocumentImplCopyWith<_$LegalDocumentImpl> get copyWith =>
      __$$LegalDocumentImplCopyWithImpl<_$LegalDocumentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LegalDocumentImplToJson(this);
  }
}

abstract class _LegalDocument implements LegalDocument {
  const factory _LegalDocument({
    required final String id,
    required final String userId,
    required final String title,
    required final DocumentTemplateType type,
    required final DocumentStatus status,
    required final Map<String, dynamic> formData,
    final String? generatedContent,
    final String? fileUrl,
    final String? fileName,
    final int? fileSize,
    final String? language,
    final String? tone,
    final List<DocumentClause>? clauses,
    final List<String>? tags,
    final DateTime? createdAt,
    final DateTime? updatedAt,
    final DateTime? finalizedAt,
  }) = _$LegalDocumentImpl;

  factory _LegalDocument.fromJson(Map<String, dynamic> json) =
      _$LegalDocumentImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get title;
  @override
  DocumentTemplateType get type;
  @override
  DocumentStatus get status;
  @override
  Map<String, dynamic> get formData;
  @override
  String? get generatedContent;
  @override
  String? get fileUrl;
  @override
  String? get fileName;
  @override
  int? get fileSize;
  @override
  String? get language;
  @override
  String? get tone;
  @override
  List<DocumentClause>? get clauses;
  @override
  List<String>? get tags;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get finalizedAt;

  /// Create a copy of LegalDocument
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LegalDocumentImplCopyWith<_$LegalDocumentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DocumentClause _$DocumentClauseFromJson(Map<String, dynamic> json) {
  return _DocumentClause.fromJson(json);
}

/// @nodoc
mixin _$DocumentClause {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  bool get isRequired => throw _privateConstructorUsedError;
  bool get isAiSuggested => throw _privateConstructorUsedError;
  String? get riskLevel => throw _privateConstructorUsedError;
  String? get suggestion => throw _privateConstructorUsedError;

  /// Serializes this DocumentClause to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentClause
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentClauseCopyWith<DocumentClause> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentClauseCopyWith<$Res> {
  factory $DocumentClauseCopyWith(
    DocumentClause value,
    $Res Function(DocumentClause) then,
  ) = _$DocumentClauseCopyWithImpl<$Res, DocumentClause>;
  @useResult
  $Res call({
    String id,
    String title,
    String content,
    bool isRequired,
    bool isAiSuggested,
    String? riskLevel,
    String? suggestion,
  });
}

/// @nodoc
class _$DocumentClauseCopyWithImpl<$Res, $Val extends DocumentClause>
    implements $DocumentClauseCopyWith<$Res> {
  _$DocumentClauseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentClause
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = null,
    Object? isRequired = null,
    Object? isAiSuggested = null,
    Object? riskLevel = freezed,
    Object? suggestion = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            isRequired: null == isRequired
                ? _value.isRequired
                : isRequired // ignore: cast_nullable_to_non_nullable
                      as bool,
            isAiSuggested: null == isAiSuggested
                ? _value.isAiSuggested
                : isAiSuggested // ignore: cast_nullable_to_non_nullable
                      as bool,
            riskLevel: freezed == riskLevel
                ? _value.riskLevel
                : riskLevel // ignore: cast_nullable_to_non_nullable
                      as String?,
            suggestion: freezed == suggestion
                ? _value.suggestion
                : suggestion // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocumentClauseImplCopyWith<$Res>
    implements $DocumentClauseCopyWith<$Res> {
  factory _$$DocumentClauseImplCopyWith(
    _$DocumentClauseImpl value,
    $Res Function(_$DocumentClauseImpl) then,
  ) = __$$DocumentClauseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String content,
    bool isRequired,
    bool isAiSuggested,
    String? riskLevel,
    String? suggestion,
  });
}

/// @nodoc
class __$$DocumentClauseImplCopyWithImpl<$Res>
    extends _$DocumentClauseCopyWithImpl<$Res, _$DocumentClauseImpl>
    implements _$$DocumentClauseImplCopyWith<$Res> {
  __$$DocumentClauseImplCopyWithImpl(
    _$DocumentClauseImpl _value,
    $Res Function(_$DocumentClauseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocumentClause
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = null,
    Object? isRequired = null,
    Object? isAiSuggested = null,
    Object? riskLevel = freezed,
    Object? suggestion = freezed,
  }) {
    return _then(
      _$DocumentClauseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        isRequired: null == isRequired
            ? _value.isRequired
            : isRequired // ignore: cast_nullable_to_non_nullable
                  as bool,
        isAiSuggested: null == isAiSuggested
            ? _value.isAiSuggested
            : isAiSuggested // ignore: cast_nullable_to_non_nullable
                  as bool,
        riskLevel: freezed == riskLevel
            ? _value.riskLevel
            : riskLevel // ignore: cast_nullable_to_non_nullable
                  as String?,
        suggestion: freezed == suggestion
            ? _value.suggestion
            : suggestion // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentClauseImpl implements _DocumentClause {
  const _$DocumentClauseImpl({
    required this.id,
    required this.title,
    required this.content,
    required this.isRequired,
    this.isAiSuggested = false,
    this.riskLevel,
    this.suggestion,
  });

  factory _$DocumentClauseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentClauseImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String content;
  @override
  final bool isRequired;
  @override
  @JsonKey()
  final bool isAiSuggested;
  @override
  final String? riskLevel;
  @override
  final String? suggestion;

  @override
  String toString() {
    return 'DocumentClause(id: $id, title: $title, content: $content, isRequired: $isRequired, isAiSuggested: $isAiSuggested, riskLevel: $riskLevel, suggestion: $suggestion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentClauseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.isRequired, isRequired) ||
                other.isRequired == isRequired) &&
            (identical(other.isAiSuggested, isAiSuggested) ||
                other.isAiSuggested == isAiSuggested) &&
            (identical(other.riskLevel, riskLevel) ||
                other.riskLevel == riskLevel) &&
            (identical(other.suggestion, suggestion) ||
                other.suggestion == suggestion));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    content,
    isRequired,
    isAiSuggested,
    riskLevel,
    suggestion,
  );

  /// Create a copy of DocumentClause
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentClauseImplCopyWith<_$DocumentClauseImpl> get copyWith =>
      __$$DocumentClauseImplCopyWithImpl<_$DocumentClauseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentClauseImplToJson(this);
  }
}

abstract class _DocumentClause implements DocumentClause {
  const factory _DocumentClause({
    required final String id,
    required final String title,
    required final String content,
    required final bool isRequired,
    final bool isAiSuggested,
    final String? riskLevel,
    final String? suggestion,
  }) = _$DocumentClauseImpl;

  factory _DocumentClause.fromJson(Map<String, dynamic> json) =
      _$DocumentClauseImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get content;
  @override
  bool get isRequired;
  @override
  bool get isAiSuggested;
  @override
  String? get riskLevel;
  @override
  String? get suggestion;

  /// Create a copy of DocumentClause
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentClauseImplCopyWith<_$DocumentClauseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DocumentAnalysis _$DocumentAnalysisFromJson(Map<String, dynamic> json) {
  return _DocumentAnalysis.fromJson(json);
}

/// @nodoc
mixin _$DocumentAnalysis {
  String get documentId => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;
  List<String> get keyParties => throw _privateConstructorUsedError;
  List<String> get keyDates => throw _privateConstructorUsedError;
  List<String> get obligations => throw _privateConstructorUsedError;
  List<RiskFlag> get risks => throw _privateConstructorUsedError;
  List<String> get missingClauses => throw _privateConstructorUsedError;
  List<String> get suggestedImprovements => throw _privateConstructorUsedError;
  DateTime? get analyzedAt => throw _privateConstructorUsedError;

  /// Serializes this DocumentAnalysis to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentAnalysisCopyWith<DocumentAnalysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentAnalysisCopyWith<$Res> {
  factory $DocumentAnalysisCopyWith(
    DocumentAnalysis value,
    $Res Function(DocumentAnalysis) then,
  ) = _$DocumentAnalysisCopyWithImpl<$Res, DocumentAnalysis>;
  @useResult
  $Res call({
    String documentId,
    String summary,
    List<String> keyParties,
    List<String> keyDates,
    List<String> obligations,
    List<RiskFlag> risks,
    List<String> missingClauses,
    List<String> suggestedImprovements,
    DateTime? analyzedAt,
  });
}

/// @nodoc
class _$DocumentAnalysisCopyWithImpl<$Res, $Val extends DocumentAnalysis>
    implements $DocumentAnalysisCopyWith<$Res> {
  _$DocumentAnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = null,
    Object? summary = null,
    Object? keyParties = null,
    Object? keyDates = null,
    Object? obligations = null,
    Object? risks = null,
    Object? missingClauses = null,
    Object? suggestedImprovements = null,
    Object? analyzedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            documentId: null == documentId
                ? _value.documentId
                : documentId // ignore: cast_nullable_to_non_nullable
                      as String,
            summary: null == summary
                ? _value.summary
                : summary // ignore: cast_nullable_to_non_nullable
                      as String,
            keyParties: null == keyParties
                ? _value.keyParties
                : keyParties // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            keyDates: null == keyDates
                ? _value.keyDates
                : keyDates // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            obligations: null == obligations
                ? _value.obligations
                : obligations // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            risks: null == risks
                ? _value.risks
                : risks // ignore: cast_nullable_to_non_nullable
                      as List<RiskFlag>,
            missingClauses: null == missingClauses
                ? _value.missingClauses
                : missingClauses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            suggestedImprovements: null == suggestedImprovements
                ? _value.suggestedImprovements
                : suggestedImprovements // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            analyzedAt: freezed == analyzedAt
                ? _value.analyzedAt
                : analyzedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocumentAnalysisImplCopyWith<$Res>
    implements $DocumentAnalysisCopyWith<$Res> {
  factory _$$DocumentAnalysisImplCopyWith(
    _$DocumentAnalysisImpl value,
    $Res Function(_$DocumentAnalysisImpl) then,
  ) = __$$DocumentAnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String documentId,
    String summary,
    List<String> keyParties,
    List<String> keyDates,
    List<String> obligations,
    List<RiskFlag> risks,
    List<String> missingClauses,
    List<String> suggestedImprovements,
    DateTime? analyzedAt,
  });
}

/// @nodoc
class __$$DocumentAnalysisImplCopyWithImpl<$Res>
    extends _$DocumentAnalysisCopyWithImpl<$Res, _$DocumentAnalysisImpl>
    implements _$$DocumentAnalysisImplCopyWith<$Res> {
  __$$DocumentAnalysisImplCopyWithImpl(
    _$DocumentAnalysisImpl _value,
    $Res Function(_$DocumentAnalysisImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocumentAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentId = null,
    Object? summary = null,
    Object? keyParties = null,
    Object? keyDates = null,
    Object? obligations = null,
    Object? risks = null,
    Object? missingClauses = null,
    Object? suggestedImprovements = null,
    Object? analyzedAt = freezed,
  }) {
    return _then(
      _$DocumentAnalysisImpl(
        documentId: null == documentId
            ? _value.documentId
            : documentId // ignore: cast_nullable_to_non_nullable
                  as String,
        summary: null == summary
            ? _value.summary
            : summary // ignore: cast_nullable_to_non_nullable
                  as String,
        keyParties: null == keyParties
            ? _value._keyParties
            : keyParties // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        keyDates: null == keyDates
            ? _value._keyDates
            : keyDates // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        obligations: null == obligations
            ? _value._obligations
            : obligations // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        risks: null == risks
            ? _value._risks
            : risks // ignore: cast_nullable_to_non_nullable
                  as List<RiskFlag>,
        missingClauses: null == missingClauses
            ? _value._missingClauses
            : missingClauses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        suggestedImprovements: null == suggestedImprovements
            ? _value._suggestedImprovements
            : suggestedImprovements // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        analyzedAt: freezed == analyzedAt
            ? _value.analyzedAt
            : analyzedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentAnalysisImpl implements _DocumentAnalysis {
  const _$DocumentAnalysisImpl({
    required this.documentId,
    required this.summary,
    required final List<String> keyParties,
    required final List<String> keyDates,
    required final List<String> obligations,
    required final List<RiskFlag> risks,
    required final List<String> missingClauses,
    required final List<String> suggestedImprovements,
    this.analyzedAt,
  }) : _keyParties = keyParties,
       _keyDates = keyDates,
       _obligations = obligations,
       _risks = risks,
       _missingClauses = missingClauses,
       _suggestedImprovements = suggestedImprovements;

  factory _$DocumentAnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentAnalysisImplFromJson(json);

  @override
  final String documentId;
  @override
  final String summary;
  final List<String> _keyParties;
  @override
  List<String> get keyParties {
    if (_keyParties is EqualUnmodifiableListView) return _keyParties;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_keyParties);
  }

  final List<String> _keyDates;
  @override
  List<String> get keyDates {
    if (_keyDates is EqualUnmodifiableListView) return _keyDates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_keyDates);
  }

  final List<String> _obligations;
  @override
  List<String> get obligations {
    if (_obligations is EqualUnmodifiableListView) return _obligations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_obligations);
  }

  final List<RiskFlag> _risks;
  @override
  List<RiskFlag> get risks {
    if (_risks is EqualUnmodifiableListView) return _risks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_risks);
  }

  final List<String> _missingClauses;
  @override
  List<String> get missingClauses {
    if (_missingClauses is EqualUnmodifiableListView) return _missingClauses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_missingClauses);
  }

  final List<String> _suggestedImprovements;
  @override
  List<String> get suggestedImprovements {
    if (_suggestedImprovements is EqualUnmodifiableListView)
      return _suggestedImprovements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suggestedImprovements);
  }

  @override
  final DateTime? analyzedAt;

  @override
  String toString() {
    return 'DocumentAnalysis(documentId: $documentId, summary: $summary, keyParties: $keyParties, keyDates: $keyDates, obligations: $obligations, risks: $risks, missingClauses: $missingClauses, suggestedImprovements: $suggestedImprovements, analyzedAt: $analyzedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentAnalysisImpl &&
            (identical(other.documentId, documentId) ||
                other.documentId == documentId) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            const DeepCollectionEquality().equals(
              other._keyParties,
              _keyParties,
            ) &&
            const DeepCollectionEquality().equals(other._keyDates, _keyDates) &&
            const DeepCollectionEquality().equals(
              other._obligations,
              _obligations,
            ) &&
            const DeepCollectionEquality().equals(other._risks, _risks) &&
            const DeepCollectionEquality().equals(
              other._missingClauses,
              _missingClauses,
            ) &&
            const DeepCollectionEquality().equals(
              other._suggestedImprovements,
              _suggestedImprovements,
            ) &&
            (identical(other.analyzedAt, analyzedAt) ||
                other.analyzedAt == analyzedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    documentId,
    summary,
    const DeepCollectionEquality().hash(_keyParties),
    const DeepCollectionEquality().hash(_keyDates),
    const DeepCollectionEquality().hash(_obligations),
    const DeepCollectionEquality().hash(_risks),
    const DeepCollectionEquality().hash(_missingClauses),
    const DeepCollectionEquality().hash(_suggestedImprovements),
    analyzedAt,
  );

  /// Create a copy of DocumentAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentAnalysisImplCopyWith<_$DocumentAnalysisImpl> get copyWith =>
      __$$DocumentAnalysisImplCopyWithImpl<_$DocumentAnalysisImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentAnalysisImplToJson(this);
  }
}

abstract class _DocumentAnalysis implements DocumentAnalysis {
  const factory _DocumentAnalysis({
    required final String documentId,
    required final String summary,
    required final List<String> keyParties,
    required final List<String> keyDates,
    required final List<String> obligations,
    required final List<RiskFlag> risks,
    required final List<String> missingClauses,
    required final List<String> suggestedImprovements,
    final DateTime? analyzedAt,
  }) = _$DocumentAnalysisImpl;

  factory _DocumentAnalysis.fromJson(Map<String, dynamic> json) =
      _$DocumentAnalysisImpl.fromJson;

  @override
  String get documentId;
  @override
  String get summary;
  @override
  List<String> get keyParties;
  @override
  List<String> get keyDates;
  @override
  List<String> get obligations;
  @override
  List<RiskFlag> get risks;
  @override
  List<String> get missingClauses;
  @override
  List<String> get suggestedImprovements;
  @override
  DateTime? get analyzedAt;

  /// Create a copy of DocumentAnalysis
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentAnalysisImplCopyWith<_$DocumentAnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RiskFlag _$RiskFlagFromJson(Map<String, dynamic> json) {
  return _RiskFlag.fromJson(json);
}

/// @nodoc
mixin _$RiskFlag {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  RiskLevel get level => throw _privateConstructorUsedError;
  String? get clauseReference => throw _privateConstructorUsedError;
  String? get recommendation => throw _privateConstructorUsedError;

  /// Serializes this RiskFlag to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiskFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiskFlagCopyWith<RiskFlag> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiskFlagCopyWith<$Res> {
  factory $RiskFlagCopyWith(RiskFlag value, $Res Function(RiskFlag) then) =
      _$RiskFlagCopyWithImpl<$Res, RiskFlag>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    RiskLevel level,
    String? clauseReference,
    String? recommendation,
  });
}

/// @nodoc
class _$RiskFlagCopyWithImpl<$Res, $Val extends RiskFlag>
    implements $RiskFlagCopyWith<$Res> {
  _$RiskFlagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiskFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? level = null,
    Object? clauseReference = freezed,
    Object? recommendation = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            level: null == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as RiskLevel,
            clauseReference: freezed == clauseReference
                ? _value.clauseReference
                : clauseReference // ignore: cast_nullable_to_non_nullable
                      as String?,
            recommendation: freezed == recommendation
                ? _value.recommendation
                : recommendation // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiskFlagImplCopyWith<$Res>
    implements $RiskFlagCopyWith<$Res> {
  factory _$$RiskFlagImplCopyWith(
    _$RiskFlagImpl value,
    $Res Function(_$RiskFlagImpl) then,
  ) = __$$RiskFlagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    RiskLevel level,
    String? clauseReference,
    String? recommendation,
  });
}

/// @nodoc
class __$$RiskFlagImplCopyWithImpl<$Res>
    extends _$RiskFlagCopyWithImpl<$Res, _$RiskFlagImpl>
    implements _$$RiskFlagImplCopyWith<$Res> {
  __$$RiskFlagImplCopyWithImpl(
    _$RiskFlagImpl _value,
    $Res Function(_$RiskFlagImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiskFlag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? level = null,
    Object? clauseReference = freezed,
    Object? recommendation = freezed,
  }) {
    return _then(
      _$RiskFlagImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        level: null == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as RiskLevel,
        clauseReference: freezed == clauseReference
            ? _value.clauseReference
            : clauseReference // ignore: cast_nullable_to_non_nullable
                  as String?,
        recommendation: freezed == recommendation
            ? _value.recommendation
            : recommendation // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiskFlagImpl implements _RiskFlag {
  const _$RiskFlagImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    this.clauseReference,
    this.recommendation,
  });

  factory _$RiskFlagImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiskFlagImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final RiskLevel level;
  @override
  final String? clauseReference;
  @override
  final String? recommendation;

  @override
  String toString() {
    return 'RiskFlag(id: $id, title: $title, description: $description, level: $level, clauseReference: $clauseReference, recommendation: $recommendation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiskFlagImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.clauseReference, clauseReference) ||
                other.clauseReference == clauseReference) &&
            (identical(other.recommendation, recommendation) ||
                other.recommendation == recommendation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    level,
    clauseReference,
    recommendation,
  );

  /// Create a copy of RiskFlag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiskFlagImplCopyWith<_$RiskFlagImpl> get copyWith =>
      __$$RiskFlagImplCopyWithImpl<_$RiskFlagImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiskFlagImplToJson(this);
  }
}

abstract class _RiskFlag implements RiskFlag {
  const factory _RiskFlag({
    required final String id,
    required final String title,
    required final String description,
    required final RiskLevel level,
    final String? clauseReference,
    final String? recommendation,
  }) = _$RiskFlagImpl;

  factory _RiskFlag.fromJson(Map<String, dynamic> json) =
      _$RiskFlagImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  RiskLevel get level;
  @override
  String? get clauseReference;
  @override
  String? get recommendation;

  /// Create a copy of RiskFlag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiskFlagImplCopyWith<_$RiskFlagImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
