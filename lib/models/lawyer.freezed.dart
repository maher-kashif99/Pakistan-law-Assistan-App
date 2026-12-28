// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lawyer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Lawyer _$LawyerFromJson(Map<String, dynamic> json) {
  return _Lawyer.fromJson(json);
}

/// @nodoc
mixin _$Lawyer {
  String get id => throw _privateConstructorUsedError;
  User get user => throw _privateConstructorUsedError;
  String get specialization => throw _privateConstructorUsedError;
  int get yearsOfExperience => throw _privateConstructorUsedError;
  double get consultationFee => throw _privateConstructorUsedError;
  double get rating => throw _privateConstructorUsedError;
  int get reviewCount => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  bool get isAvailable => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  List<String>? get education => throw _privateConstructorUsedError;
  List<String>? get barAffiliations => throw _privateConstructorUsedError;
  List<String>? get languages => throw _privateConstructorUsedError;
  List<String>? get practiceAreas => throw _privateConstructorUsedError;
  Map<String, dynamic>? get availability => throw _privateConstructorUsedError;
  String? get officeAddress => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get courtJurisdiction => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Lawyer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LawyerCopyWith<Lawyer> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LawyerCopyWith<$Res> {
  factory $LawyerCopyWith(Lawyer value, $Res Function(Lawyer) then) =
      _$LawyerCopyWithImpl<$Res, Lawyer>;
  @useResult
  $Res call({
    String id,
    User user,
    String specialization,
    int yearsOfExperience,
    double consultationFee,
    double rating,
    int reviewCount,
    bool isVerified,
    bool isAvailable,
    String? bio,
    List<String>? education,
    List<String>? barAffiliations,
    List<String>? languages,
    List<String>? practiceAreas,
    Map<String, dynamic>? availability,
    String? officeAddress,
    String? city,
    String? courtJurisdiction,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  $UserCopyWith<$Res> get user;
}

/// @nodoc
class _$LawyerCopyWithImpl<$Res, $Val extends Lawyer>
    implements $LawyerCopyWith<$Res> {
  _$LawyerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? specialization = null,
    Object? yearsOfExperience = null,
    Object? consultationFee = null,
    Object? rating = null,
    Object? reviewCount = null,
    Object? isVerified = null,
    Object? isAvailable = null,
    Object? bio = freezed,
    Object? education = freezed,
    Object? barAffiliations = freezed,
    Object? languages = freezed,
    Object? practiceAreas = freezed,
    Object? availability = freezed,
    Object? officeAddress = freezed,
    Object? city = freezed,
    Object? courtJurisdiction = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as User,
            specialization: null == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String,
            yearsOfExperience: null == yearsOfExperience
                ? _value.yearsOfExperience
                : yearsOfExperience // ignore: cast_nullable_to_non_nullable
                      as int,
            consultationFee: null == consultationFee
                ? _value.consultationFee
                : consultationFee // ignore: cast_nullable_to_non_nullable
                      as double,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double,
            reviewCount: null == reviewCount
                ? _value.reviewCount
                : reviewCount // ignore: cast_nullable_to_non_nullable
                      as int,
            isVerified: null == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool,
            isAvailable: null == isAvailable
                ? _value.isAvailable
                : isAvailable // ignore: cast_nullable_to_non_nullable
                      as bool,
            bio: freezed == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String?,
            education: freezed == education
                ? _value.education
                : education // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            barAffiliations: freezed == barAffiliations
                ? _value.barAffiliations
                : barAffiliations // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            languages: freezed == languages
                ? _value.languages
                : languages // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            practiceAreas: freezed == practiceAreas
                ? _value.practiceAreas
                : practiceAreas // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            availability: freezed == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            officeAddress: freezed == officeAddress
                ? _value.officeAddress
                : officeAddress // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            courtJurisdiction: freezed == courtJurisdiction
                ? _value.courtJurisdiction
                : courtJurisdiction // ignore: cast_nullable_to_non_nullable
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

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LawyerImplCopyWith<$Res> implements $LawyerCopyWith<$Res> {
  factory _$$LawyerImplCopyWith(
    _$LawyerImpl value,
    $Res Function(_$LawyerImpl) then,
  ) = __$$LawyerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    User user,
    String specialization,
    int yearsOfExperience,
    double consultationFee,
    double rating,
    int reviewCount,
    bool isVerified,
    bool isAvailable,
    String? bio,
    List<String>? education,
    List<String>? barAffiliations,
    List<String>? languages,
    List<String>? practiceAreas,
    Map<String, dynamic>? availability,
    String? officeAddress,
    String? city,
    String? courtJurisdiction,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  @override
  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$LawyerImplCopyWithImpl<$Res>
    extends _$LawyerCopyWithImpl<$Res, _$LawyerImpl>
    implements _$$LawyerImplCopyWith<$Res> {
  __$$LawyerImplCopyWithImpl(
    _$LawyerImpl _value,
    $Res Function(_$LawyerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? specialization = null,
    Object? yearsOfExperience = null,
    Object? consultationFee = null,
    Object? rating = null,
    Object? reviewCount = null,
    Object? isVerified = null,
    Object? isAvailable = null,
    Object? bio = freezed,
    Object? education = freezed,
    Object? barAffiliations = freezed,
    Object? languages = freezed,
    Object? practiceAreas = freezed,
    Object? availability = freezed,
    Object? officeAddress = freezed,
    Object? city = freezed,
    Object? courtJurisdiction = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$LawyerImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User,
        specialization: null == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String,
        yearsOfExperience: null == yearsOfExperience
            ? _value.yearsOfExperience
            : yearsOfExperience // ignore: cast_nullable_to_non_nullable
                  as int,
        consultationFee: null == consultationFee
            ? _value.consultationFee
            : consultationFee // ignore: cast_nullable_to_non_nullable
                  as double,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double,
        reviewCount: null == reviewCount
            ? _value.reviewCount
            : reviewCount // ignore: cast_nullable_to_non_nullable
                  as int,
        isVerified: null == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool,
        isAvailable: null == isAvailable
            ? _value.isAvailable
            : isAvailable // ignore: cast_nullable_to_non_nullable
                  as bool,
        bio: freezed == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String?,
        education: freezed == education
            ? _value._education
            : education // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        barAffiliations: freezed == barAffiliations
            ? _value._barAffiliations
            : barAffiliations // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        languages: freezed == languages
            ? _value._languages
            : languages // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        practiceAreas: freezed == practiceAreas
            ? _value._practiceAreas
            : practiceAreas // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        availability: freezed == availability
            ? _value._availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        officeAddress: freezed == officeAddress
            ? _value.officeAddress
            : officeAddress // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        courtJurisdiction: freezed == courtJurisdiction
            ? _value.courtJurisdiction
            : courtJurisdiction // ignore: cast_nullable_to_non_nullable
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
class _$LawyerImpl implements _Lawyer {
  const _$LawyerImpl({
    required this.id,
    required this.user,
    required this.specialization,
    required this.yearsOfExperience,
    required this.consultationFee,
    required this.rating,
    required this.reviewCount,
    required this.isVerified,
    required this.isAvailable,
    this.bio,
    final List<String>? education,
    final List<String>? barAffiliations,
    final List<String>? languages,
    final List<String>? practiceAreas,
    final Map<String, dynamic>? availability,
    this.officeAddress,
    this.city,
    this.courtJurisdiction,
    this.createdAt,
    this.updatedAt,
  }) : _education = education,
       _barAffiliations = barAffiliations,
       _languages = languages,
       _practiceAreas = practiceAreas,
       _availability = availability;

  factory _$LawyerImpl.fromJson(Map<String, dynamic> json) =>
      _$$LawyerImplFromJson(json);

  @override
  final String id;
  @override
  final User user;
  @override
  final String specialization;
  @override
  final int yearsOfExperience;
  @override
  final double consultationFee;
  @override
  final double rating;
  @override
  final int reviewCount;
  @override
  final bool isVerified;
  @override
  final bool isAvailable;
  @override
  final String? bio;
  final List<String>? _education;
  @override
  List<String>? get education {
    final value = _education;
    if (value == null) return null;
    if (_education is EqualUnmodifiableListView) return _education;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _barAffiliations;
  @override
  List<String>? get barAffiliations {
    final value = _barAffiliations;
    if (value == null) return null;
    if (_barAffiliations is EqualUnmodifiableListView) return _barAffiliations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _languages;
  @override
  List<String>? get languages {
    final value = _languages;
    if (value == null) return null;
    if (_languages is EqualUnmodifiableListView) return _languages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _practiceAreas;
  @override
  List<String>? get practiceAreas {
    final value = _practiceAreas;
    if (value == null) return null;
    if (_practiceAreas is EqualUnmodifiableListView) return _practiceAreas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final Map<String, dynamic>? _availability;
  @override
  Map<String, dynamic>? get availability {
    final value = _availability;
    if (value == null) return null;
    if (_availability is EqualUnmodifiableMapView) return _availability;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final String? officeAddress;
  @override
  final String? city;
  @override
  final String? courtJurisdiction;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Lawyer(id: $id, user: $user, specialization: $specialization, yearsOfExperience: $yearsOfExperience, consultationFee: $consultationFee, rating: $rating, reviewCount: $reviewCount, isVerified: $isVerified, isAvailable: $isAvailable, bio: $bio, education: $education, barAffiliations: $barAffiliations, languages: $languages, practiceAreas: $practiceAreas, availability: $availability, officeAddress: $officeAddress, city: $city, courtJurisdiction: $courtJurisdiction, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LawyerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.yearsOfExperience, yearsOfExperience) ||
                other.yearsOfExperience == yearsOfExperience) &&
            (identical(other.consultationFee, consultationFee) ||
                other.consultationFee == consultationFee) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality().equals(
              other._education,
              _education,
            ) &&
            const DeepCollectionEquality().equals(
              other._barAffiliations,
              _barAffiliations,
            ) &&
            const DeepCollectionEquality().equals(
              other._languages,
              _languages,
            ) &&
            const DeepCollectionEquality().equals(
              other._practiceAreas,
              _practiceAreas,
            ) &&
            const DeepCollectionEquality().equals(
              other._availability,
              _availability,
            ) &&
            (identical(other.officeAddress, officeAddress) ||
                other.officeAddress == officeAddress) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.courtJurisdiction, courtJurisdiction) ||
                other.courtJurisdiction == courtJurisdiction) &&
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
    user,
    specialization,
    yearsOfExperience,
    consultationFee,
    rating,
    reviewCount,
    isVerified,
    isAvailable,
    bio,
    const DeepCollectionEquality().hash(_education),
    const DeepCollectionEquality().hash(_barAffiliations),
    const DeepCollectionEquality().hash(_languages),
    const DeepCollectionEquality().hash(_practiceAreas),
    const DeepCollectionEquality().hash(_availability),
    officeAddress,
    city,
    courtJurisdiction,
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LawyerImplCopyWith<_$LawyerImpl> get copyWith =>
      __$$LawyerImplCopyWithImpl<_$LawyerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LawyerImplToJson(this);
  }
}

abstract class _Lawyer implements Lawyer {
  const factory _Lawyer({
    required final String id,
    required final User user,
    required final String specialization,
    required final int yearsOfExperience,
    required final double consultationFee,
    required final double rating,
    required final int reviewCount,
    required final bool isVerified,
    required final bool isAvailable,
    final String? bio,
    final List<String>? education,
    final List<String>? barAffiliations,
    final List<String>? languages,
    final List<String>? practiceAreas,
    final Map<String, dynamic>? availability,
    final String? officeAddress,
    final String? city,
    final String? courtJurisdiction,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$LawyerImpl;

  factory _Lawyer.fromJson(Map<String, dynamic> json) = _$LawyerImpl.fromJson;

  @override
  String get id;
  @override
  User get user;
  @override
  String get specialization;
  @override
  int get yearsOfExperience;
  @override
  double get consultationFee;
  @override
  double get rating;
  @override
  int get reviewCount;
  @override
  bool get isVerified;
  @override
  bool get isAvailable;
  @override
  String? get bio;
  @override
  List<String>? get education;
  @override
  List<String>? get barAffiliations;
  @override
  List<String>? get languages;
  @override
  List<String>? get practiceAreas;
  @override
  Map<String, dynamic>? get availability;
  @override
  String? get officeAddress;
  @override
  String? get city;
  @override
  String? get courtJurisdiction;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Lawyer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LawyerImplCopyWith<_$LawyerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LawyerSearchFilters _$LawyerSearchFiltersFromJson(Map<String, dynamic> json) {
  return _LawyerSearchFilters.fromJson(json);
}

/// @nodoc
mixin _$LawyerSearchFilters {
  String? get query => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get specialization => throw _privateConstructorUsedError;
  int? get minExperience => throw _privateConstructorUsedError;
  int? get maxExperience => throw _privateConstructorUsedError;
  double? get minRating => throw _privateConstructorUsedError;
  double? get minFee => throw _privateConstructorUsedError;
  double? get maxFee => throw _privateConstructorUsedError;
  List<String>? get languages => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  bool? get isAvailable => throw _privateConstructorUsedError;
  String? get sortBy => throw _privateConstructorUsedError;
  bool? get sortAscending => throw _privateConstructorUsedError;

  /// Serializes this LawyerSearchFilters to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LawyerSearchFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LawyerSearchFiltersCopyWith<LawyerSearchFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LawyerSearchFiltersCopyWith<$Res> {
  factory $LawyerSearchFiltersCopyWith(
    LawyerSearchFilters value,
    $Res Function(LawyerSearchFilters) then,
  ) = _$LawyerSearchFiltersCopyWithImpl<$Res, LawyerSearchFilters>;
  @useResult
  $Res call({
    String? query,
    String? city,
    String? specialization,
    int? minExperience,
    int? maxExperience,
    double? minRating,
    double? minFee,
    double? maxFee,
    List<String>? languages,
    bool? isVerified,
    bool? isAvailable,
    String? sortBy,
    bool? sortAscending,
  });
}

/// @nodoc
class _$LawyerSearchFiltersCopyWithImpl<$Res, $Val extends LawyerSearchFilters>
    implements $LawyerSearchFiltersCopyWith<$Res> {
  _$LawyerSearchFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LawyerSearchFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = freezed,
    Object? city = freezed,
    Object? specialization = freezed,
    Object? minExperience = freezed,
    Object? maxExperience = freezed,
    Object? minRating = freezed,
    Object? minFee = freezed,
    Object? maxFee = freezed,
    Object? languages = freezed,
    Object? isVerified = freezed,
    Object? isAvailable = freezed,
    Object? sortBy = freezed,
    Object? sortAscending = freezed,
  }) {
    return _then(
      _value.copyWith(
            query: freezed == query
                ? _value.query
                : query // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            specialization: freezed == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String?,
            minExperience: freezed == minExperience
                ? _value.minExperience
                : minExperience // ignore: cast_nullable_to_non_nullable
                      as int?,
            maxExperience: freezed == maxExperience
                ? _value.maxExperience
                : maxExperience // ignore: cast_nullable_to_non_nullable
                      as int?,
            minRating: freezed == minRating
                ? _value.minRating
                : minRating // ignore: cast_nullable_to_non_nullable
                      as double?,
            minFee: freezed == minFee
                ? _value.minFee
                : minFee // ignore: cast_nullable_to_non_nullable
                      as double?,
            maxFee: freezed == maxFee
                ? _value.maxFee
                : maxFee // ignore: cast_nullable_to_non_nullable
                      as double?,
            languages: freezed == languages
                ? _value.languages
                : languages // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            isVerified: freezed == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool?,
            isAvailable: freezed == isAvailable
                ? _value.isAvailable
                : isAvailable // ignore: cast_nullable_to_non_nullable
                      as bool?,
            sortBy: freezed == sortBy
                ? _value.sortBy
                : sortBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            sortAscending: freezed == sortAscending
                ? _value.sortAscending
                : sortAscending // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LawyerSearchFiltersImplCopyWith<$Res>
    implements $LawyerSearchFiltersCopyWith<$Res> {
  factory _$$LawyerSearchFiltersImplCopyWith(
    _$LawyerSearchFiltersImpl value,
    $Res Function(_$LawyerSearchFiltersImpl) then,
  ) = __$$LawyerSearchFiltersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? query,
    String? city,
    String? specialization,
    int? minExperience,
    int? maxExperience,
    double? minRating,
    double? minFee,
    double? maxFee,
    List<String>? languages,
    bool? isVerified,
    bool? isAvailable,
    String? sortBy,
    bool? sortAscending,
  });
}

/// @nodoc
class __$$LawyerSearchFiltersImplCopyWithImpl<$Res>
    extends _$LawyerSearchFiltersCopyWithImpl<$Res, _$LawyerSearchFiltersImpl>
    implements _$$LawyerSearchFiltersImplCopyWith<$Res> {
  __$$LawyerSearchFiltersImplCopyWithImpl(
    _$LawyerSearchFiltersImpl _value,
    $Res Function(_$LawyerSearchFiltersImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LawyerSearchFilters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = freezed,
    Object? city = freezed,
    Object? specialization = freezed,
    Object? minExperience = freezed,
    Object? maxExperience = freezed,
    Object? minRating = freezed,
    Object? minFee = freezed,
    Object? maxFee = freezed,
    Object? languages = freezed,
    Object? isVerified = freezed,
    Object? isAvailable = freezed,
    Object? sortBy = freezed,
    Object? sortAscending = freezed,
  }) {
    return _then(
      _$LawyerSearchFiltersImpl(
        query: freezed == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        specialization: freezed == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String?,
        minExperience: freezed == minExperience
            ? _value.minExperience
            : minExperience // ignore: cast_nullable_to_non_nullable
                  as int?,
        maxExperience: freezed == maxExperience
            ? _value.maxExperience
            : maxExperience // ignore: cast_nullable_to_non_nullable
                  as int?,
        minRating: freezed == minRating
            ? _value.minRating
            : minRating // ignore: cast_nullable_to_non_nullable
                  as double?,
        minFee: freezed == minFee
            ? _value.minFee
            : minFee // ignore: cast_nullable_to_non_nullable
                  as double?,
        maxFee: freezed == maxFee
            ? _value.maxFee
            : maxFee // ignore: cast_nullable_to_non_nullable
                  as double?,
        languages: freezed == languages
            ? _value._languages
            : languages // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        isVerified: freezed == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool?,
        isAvailable: freezed == isAvailable
            ? _value.isAvailable
            : isAvailable // ignore: cast_nullable_to_non_nullable
                  as bool?,
        sortBy: freezed == sortBy
            ? _value.sortBy
            : sortBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        sortAscending: freezed == sortAscending
            ? _value.sortAscending
            : sortAscending // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LawyerSearchFiltersImpl implements _LawyerSearchFilters {
  const _$LawyerSearchFiltersImpl({
    this.query,
    this.city,
    this.specialization,
    this.minExperience,
    this.maxExperience,
    this.minRating,
    this.minFee,
    this.maxFee,
    final List<String>? languages,
    this.isVerified,
    this.isAvailable,
    this.sortBy,
    this.sortAscending,
  }) : _languages = languages;

  factory _$LawyerSearchFiltersImpl.fromJson(Map<String, dynamic> json) =>
      _$$LawyerSearchFiltersImplFromJson(json);

  @override
  final String? query;
  @override
  final String? city;
  @override
  final String? specialization;
  @override
  final int? minExperience;
  @override
  final int? maxExperience;
  @override
  final double? minRating;
  @override
  final double? minFee;
  @override
  final double? maxFee;
  final List<String>? _languages;
  @override
  List<String>? get languages {
    final value = _languages;
    if (value == null) return null;
    if (_languages is EqualUnmodifiableListView) return _languages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? isVerified;
  @override
  final bool? isAvailable;
  @override
  final String? sortBy;
  @override
  final bool? sortAscending;

  @override
  String toString() {
    return 'LawyerSearchFilters(query: $query, city: $city, specialization: $specialization, minExperience: $minExperience, maxExperience: $maxExperience, minRating: $minRating, minFee: $minFee, maxFee: $maxFee, languages: $languages, isVerified: $isVerified, isAvailable: $isAvailable, sortBy: $sortBy, sortAscending: $sortAscending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LawyerSearchFiltersImpl &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.minExperience, minExperience) ||
                other.minExperience == minExperience) &&
            (identical(other.maxExperience, maxExperience) ||
                other.maxExperience == maxExperience) &&
            (identical(other.minRating, minRating) ||
                other.minRating == minRating) &&
            (identical(other.minFee, minFee) || other.minFee == minFee) &&
            (identical(other.maxFee, maxFee) || other.maxFee == maxFee) &&
            const DeepCollectionEquality().equals(
              other._languages,
              _languages,
            ) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy) &&
            (identical(other.sortAscending, sortAscending) ||
                other.sortAscending == sortAscending));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    query,
    city,
    specialization,
    minExperience,
    maxExperience,
    minRating,
    minFee,
    maxFee,
    const DeepCollectionEquality().hash(_languages),
    isVerified,
    isAvailable,
    sortBy,
    sortAscending,
  );

  /// Create a copy of LawyerSearchFilters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LawyerSearchFiltersImplCopyWith<_$LawyerSearchFiltersImpl> get copyWith =>
      __$$LawyerSearchFiltersImplCopyWithImpl<_$LawyerSearchFiltersImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LawyerSearchFiltersImplToJson(this);
  }
}

abstract class _LawyerSearchFilters implements LawyerSearchFilters {
  const factory _LawyerSearchFilters({
    final String? query,
    final String? city,
    final String? specialization,
    final int? minExperience,
    final int? maxExperience,
    final double? minRating,
    final double? minFee,
    final double? maxFee,
    final List<String>? languages,
    final bool? isVerified,
    final bool? isAvailable,
    final String? sortBy,
    final bool? sortAscending,
  }) = _$LawyerSearchFiltersImpl;

  factory _LawyerSearchFilters.fromJson(Map<String, dynamic> json) =
      _$LawyerSearchFiltersImpl.fromJson;

  @override
  String? get query;
  @override
  String? get city;
  @override
  String? get specialization;
  @override
  int? get minExperience;
  @override
  int? get maxExperience;
  @override
  double? get minRating;
  @override
  double? get minFee;
  @override
  double? get maxFee;
  @override
  List<String>? get languages;
  @override
  bool? get isVerified;
  @override
  bool? get isAvailable;
  @override
  String? get sortBy;
  @override
  bool? get sortAscending;

  /// Create a copy of LawyerSearchFilters
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LawyerSearchFiltersImplCopyWith<_$LawyerSearchFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LawyerReview _$LawyerReviewFromJson(Map<String, dynamic> json) {
  return _LawyerReview.fromJson(json);
}

/// @nodoc
mixin _$LawyerReview {
  String get id => throw _privateConstructorUsedError;
  String get lawyerId => throw _privateConstructorUsedError;
  String get clientId => throw _privateConstructorUsedError;
  String get clientName => throw _privateConstructorUsedError;
  String? get clientImageUrl => throw _privateConstructorUsedError;
  int get rating => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  List<String>? get tags => throw _privateConstructorUsedError;
  bool get isAnonymous => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this LawyerReview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LawyerReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LawyerReviewCopyWith<LawyerReview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LawyerReviewCopyWith<$Res> {
  factory $LawyerReviewCopyWith(
    LawyerReview value,
    $Res Function(LawyerReview) then,
  ) = _$LawyerReviewCopyWithImpl<$Res, LawyerReview>;
  @useResult
  $Res call({
    String id,
    String lawyerId,
    String clientId,
    String clientName,
    String? clientImageUrl,
    int rating,
    String comment,
    List<String>? tags,
    bool isAnonymous,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$LawyerReviewCopyWithImpl<$Res, $Val extends LawyerReview>
    implements $LawyerReviewCopyWith<$Res> {
  _$LawyerReviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LawyerReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lawyerId = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? clientImageUrl = freezed,
    Object? rating = null,
    Object? comment = null,
    Object? tags = freezed,
    Object? isAnonymous = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            lawyerId: null == lawyerId
                ? _value.lawyerId
                : lawyerId // ignore: cast_nullable_to_non_nullable
                      as String,
            clientId: null == clientId
                ? _value.clientId
                : clientId // ignore: cast_nullable_to_non_nullable
                      as String,
            clientName: null == clientName
                ? _value.clientName
                : clientName // ignore: cast_nullable_to_non_nullable
                      as String,
            clientImageUrl: freezed == clientImageUrl
                ? _value.clientImageUrl
                : clientImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: null == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: freezed == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            isAnonymous: null == isAnonymous
                ? _value.isAnonymous
                : isAnonymous // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$LawyerReviewImplCopyWith<$Res>
    implements $LawyerReviewCopyWith<$Res> {
  factory _$$LawyerReviewImplCopyWith(
    _$LawyerReviewImpl value,
    $Res Function(_$LawyerReviewImpl) then,
  ) = __$$LawyerReviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String lawyerId,
    String clientId,
    String clientName,
    String? clientImageUrl,
    int rating,
    String comment,
    List<String>? tags,
    bool isAnonymous,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$LawyerReviewImplCopyWithImpl<$Res>
    extends _$LawyerReviewCopyWithImpl<$Res, _$LawyerReviewImpl>
    implements _$$LawyerReviewImplCopyWith<$Res> {
  __$$LawyerReviewImplCopyWithImpl(
    _$LawyerReviewImpl _value,
    $Res Function(_$LawyerReviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LawyerReview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lawyerId = null,
    Object? clientId = null,
    Object? clientName = null,
    Object? clientImageUrl = freezed,
    Object? rating = null,
    Object? comment = null,
    Object? tags = freezed,
    Object? isAnonymous = null,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$LawyerReviewImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        lawyerId: null == lawyerId
            ? _value.lawyerId
            : lawyerId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientId: null == clientId
            ? _value.clientId
            : clientId // ignore: cast_nullable_to_non_nullable
                  as String,
        clientName: null == clientName
            ? _value.clientName
            : clientName // ignore: cast_nullable_to_non_nullable
                  as String,
        clientImageUrl: freezed == clientImageUrl
            ? _value.clientImageUrl
            : clientImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: null == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: freezed == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        isAnonymous: null == isAnonymous
            ? _value.isAnonymous
            : isAnonymous // ignore: cast_nullable_to_non_nullable
                  as bool,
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
class _$LawyerReviewImpl implements _LawyerReview {
  const _$LawyerReviewImpl({
    required this.id,
    required this.lawyerId,
    required this.clientId,
    required this.clientName,
    this.clientImageUrl,
    required this.rating,
    required this.comment,
    final List<String>? tags,
    this.isAnonymous = false,
    this.createdAt,
  }) : _tags = tags;

  factory _$LawyerReviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$LawyerReviewImplFromJson(json);

  @override
  final String id;
  @override
  final String lawyerId;
  @override
  final String clientId;
  @override
  final String clientName;
  @override
  final String? clientImageUrl;
  @override
  final int rating;
  @override
  final String comment;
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
  @JsonKey()
  final bool isAnonymous;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'LawyerReview(id: $id, lawyerId: $lawyerId, clientId: $clientId, clientName: $clientName, clientImageUrl: $clientImageUrl, rating: $rating, comment: $comment, tags: $tags, isAnonymous: $isAnonymous, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LawyerReviewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lawyerId, lawyerId) ||
                other.lawyerId == lawyerId) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId) &&
            (identical(other.clientName, clientName) ||
                other.clientName == clientName) &&
            (identical(other.clientImageUrl, clientImageUrl) ||
                other.clientImageUrl == clientImageUrl) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.isAnonymous, isAnonymous) ||
                other.isAnonymous == isAnonymous) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    lawyerId,
    clientId,
    clientName,
    clientImageUrl,
    rating,
    comment,
    const DeepCollectionEquality().hash(_tags),
    isAnonymous,
    createdAt,
  );

  /// Create a copy of LawyerReview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LawyerReviewImplCopyWith<_$LawyerReviewImpl> get copyWith =>
      __$$LawyerReviewImplCopyWithImpl<_$LawyerReviewImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LawyerReviewImplToJson(this);
  }
}

abstract class _LawyerReview implements LawyerReview {
  const factory _LawyerReview({
    required final String id,
    required final String lawyerId,
    required final String clientId,
    required final String clientName,
    final String? clientImageUrl,
    required final int rating,
    required final String comment,
    final List<String>? tags,
    final bool isAnonymous,
    final DateTime? createdAt,
  }) = _$LawyerReviewImpl;

  factory _LawyerReview.fromJson(Map<String, dynamic> json) =
      _$LawyerReviewImpl.fromJson;

  @override
  String get id;
  @override
  String get lawyerId;
  @override
  String get clientId;
  @override
  String get clientName;
  @override
  String? get clientImageUrl;
  @override
  int get rating;
  @override
  String get comment;
  @override
  List<String>? get tags;
  @override
  bool get isAnonymous;
  @override
  DateTime? get createdAt;

  /// Create a copy of LawyerReview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LawyerReviewImplCopyWith<_$LawyerReviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
