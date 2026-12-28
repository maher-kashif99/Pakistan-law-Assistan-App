// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  String get id => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get fullName => throw _privateConstructorUsedError;
  String get phoneNumber => throw _privateConstructorUsedError;
  UserRole get role => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get preferredLanguage => throw _privateConstructorUsedError;
  DateTime? get dateOfBirth => throw _privateConstructorUsedError;
  List<String>? get legalInterests =>
      throw _privateConstructorUsedError; // Lawyer specific fields
  String? get barCouncilNumber => throw _privateConstructorUsedError;
  String? get specialization => throw _privateConstructorUsedError;
  int? get yearsOfExperience => throw _privateConstructorUsedError;
  double? get consultationFee => throw _privateConstructorUsedError;
  String? get bio => throw _privateConstructorUsedError;
  List<String>? get education => throw _privateConstructorUsedError;
  List<String>? get barAffiliations => throw _privateConstructorUsedError;
  List<String>? get languages => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  double? get rating => throw _privateConstructorUsedError;
  int? get reviewCount => throw _privateConstructorUsedError;
  Map<String, dynamic>? get availability => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call({
    String id,
    String email,
    String fullName,
    String phoneNumber,
    UserRole role,
    String? profileImageUrl,
    String? city,
    String? preferredLanguage,
    DateTime? dateOfBirth,
    List<String>? legalInterests,
    String? barCouncilNumber,
    String? specialization,
    int? yearsOfExperience,
    double? consultationFee,
    String? bio,
    List<String>? education,
    List<String>? barAffiliations,
    List<String>? languages,
    bool? isVerified,
    double? rating,
    int? reviewCount,
    Map<String, dynamic>? availability,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? fullName = null,
    Object? phoneNumber = null,
    Object? role = null,
    Object? profileImageUrl = freezed,
    Object? city = freezed,
    Object? preferredLanguage = freezed,
    Object? dateOfBirth = freezed,
    Object? legalInterests = freezed,
    Object? barCouncilNumber = freezed,
    Object? specialization = freezed,
    Object? yearsOfExperience = freezed,
    Object? consultationFee = freezed,
    Object? bio = freezed,
    Object? education = freezed,
    Object? barAffiliations = freezed,
    Object? languages = freezed,
    Object? isVerified = freezed,
    Object? rating = freezed,
    Object? reviewCount = freezed,
    Object? availability = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            fullName: null == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String,
            phoneNumber: null == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as UserRole,
            profileImageUrl: freezed == profileImageUrl
                ? _value.profileImageUrl
                : profileImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            city: freezed == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                      as String?,
            preferredLanguage: freezed == preferredLanguage
                ? _value.preferredLanguage
                : preferredLanguage // ignore: cast_nullable_to_non_nullable
                      as String?,
            dateOfBirth: freezed == dateOfBirth
                ? _value.dateOfBirth
                : dateOfBirth // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            legalInterests: freezed == legalInterests
                ? _value.legalInterests
                : legalInterests // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            barCouncilNumber: freezed == barCouncilNumber
                ? _value.barCouncilNumber
                : barCouncilNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            specialization: freezed == specialization
                ? _value.specialization
                : specialization // ignore: cast_nullable_to_non_nullable
                      as String?,
            yearsOfExperience: freezed == yearsOfExperience
                ? _value.yearsOfExperience
                : yearsOfExperience // ignore: cast_nullable_to_non_nullable
                      as int?,
            consultationFee: freezed == consultationFee
                ? _value.consultationFee
                : consultationFee // ignore: cast_nullable_to_non_nullable
                      as double?,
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
            isVerified: freezed == isVerified
                ? _value.isVerified
                : isVerified // ignore: cast_nullable_to_non_nullable
                      as bool?,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as double?,
            reviewCount: freezed == reviewCount
                ? _value.reviewCount
                : reviewCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            availability: freezed == availability
                ? _value.availability
                : availability // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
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
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
    _$UserImpl value,
    $Res Function(_$UserImpl) then,
  ) = __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String email,
    String fullName,
    String phoneNumber,
    UserRole role,
    String? profileImageUrl,
    String? city,
    String? preferredLanguage,
    DateTime? dateOfBirth,
    List<String>? legalInterests,
    String? barCouncilNumber,
    String? specialization,
    int? yearsOfExperience,
    double? consultationFee,
    String? bio,
    List<String>? education,
    List<String>? barAffiliations,
    List<String>? languages,
    bool? isVerified,
    double? rating,
    int? reviewCount,
    Map<String, dynamic>? availability,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
    : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? fullName = null,
    Object? phoneNumber = null,
    Object? role = null,
    Object? profileImageUrl = freezed,
    Object? city = freezed,
    Object? preferredLanguage = freezed,
    Object? dateOfBirth = freezed,
    Object? legalInterests = freezed,
    Object? barCouncilNumber = freezed,
    Object? specialization = freezed,
    Object? yearsOfExperience = freezed,
    Object? consultationFee = freezed,
    Object? bio = freezed,
    Object? education = freezed,
    Object? barAffiliations = freezed,
    Object? languages = freezed,
    Object? isVerified = freezed,
    Object? rating = freezed,
    Object? reviewCount = freezed,
    Object? availability = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$UserImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        fullName: null == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String,
        phoneNumber: null == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as UserRole,
        profileImageUrl: freezed == profileImageUrl
            ? _value.profileImageUrl
            : profileImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        city: freezed == city
            ? _value.city
            : city // ignore: cast_nullable_to_non_nullable
                  as String?,
        preferredLanguage: freezed == preferredLanguage
            ? _value.preferredLanguage
            : preferredLanguage // ignore: cast_nullable_to_non_nullable
                  as String?,
        dateOfBirth: freezed == dateOfBirth
            ? _value.dateOfBirth
            : dateOfBirth // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        legalInterests: freezed == legalInterests
            ? _value._legalInterests
            : legalInterests // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        barCouncilNumber: freezed == barCouncilNumber
            ? _value.barCouncilNumber
            : barCouncilNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        specialization: freezed == specialization
            ? _value.specialization
            : specialization // ignore: cast_nullable_to_non_nullable
                  as String?,
        yearsOfExperience: freezed == yearsOfExperience
            ? _value.yearsOfExperience
            : yearsOfExperience // ignore: cast_nullable_to_non_nullable
                  as int?,
        consultationFee: freezed == consultationFee
            ? _value.consultationFee
            : consultationFee // ignore: cast_nullable_to_non_nullable
                  as double?,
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
        isVerified: freezed == isVerified
            ? _value.isVerified
            : isVerified // ignore: cast_nullable_to_non_nullable
                  as bool?,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as double?,
        reviewCount: freezed == reviewCount
            ? _value.reviewCount
            : reviewCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        availability: freezed == availability
            ? _value._availability
            : availability // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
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
class _$UserImpl implements _User {
  const _$UserImpl({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.role,
    this.profileImageUrl,
    this.city,
    this.preferredLanguage,
    this.dateOfBirth,
    final List<String>? legalInterests,
    this.barCouncilNumber,
    this.specialization,
    this.yearsOfExperience,
    this.consultationFee,
    this.bio,
    final List<String>? education,
    final List<String>? barAffiliations,
    final List<String>? languages,
    this.isVerified,
    this.rating,
    this.reviewCount,
    final Map<String, dynamic>? availability,
    this.createdAt,
    this.updatedAt,
  }) : _legalInterests = legalInterests,
       _education = education,
       _barAffiliations = barAffiliations,
       _languages = languages,
       _availability = availability;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String fullName;
  @override
  final String phoneNumber;
  @override
  final UserRole role;
  @override
  final String? profileImageUrl;
  @override
  final String? city;
  @override
  final String? preferredLanguage;
  @override
  final DateTime? dateOfBirth;
  final List<String>? _legalInterests;
  @override
  List<String>? get legalInterests {
    final value = _legalInterests;
    if (value == null) return null;
    if (_legalInterests is EqualUnmodifiableListView) return _legalInterests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  // Lawyer specific fields
  @override
  final String? barCouncilNumber;
  @override
  final String? specialization;
  @override
  final int? yearsOfExperience;
  @override
  final double? consultationFee;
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

  @override
  final bool? isVerified;
  @override
  final double? rating;
  @override
  final int? reviewCount;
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
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'User(id: $id, email: $email, fullName: $fullName, phoneNumber: $phoneNumber, role: $role, profileImageUrl: $profileImageUrl, city: $city, preferredLanguage: $preferredLanguage, dateOfBirth: $dateOfBirth, legalInterests: $legalInterests, barCouncilNumber: $barCouncilNumber, specialization: $specialization, yearsOfExperience: $yearsOfExperience, consultationFee: $consultationFee, bio: $bio, education: $education, barAffiliations: $barAffiliations, languages: $languages, isVerified: $isVerified, rating: $rating, reviewCount: $reviewCount, availability: $availability, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.preferredLanguage, preferredLanguage) ||
                other.preferredLanguage == preferredLanguage) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            const DeepCollectionEquality().equals(
              other._legalInterests,
              _legalInterests,
            ) &&
            (identical(other.barCouncilNumber, barCouncilNumber) ||
                other.barCouncilNumber == barCouncilNumber) &&
            (identical(other.specialization, specialization) ||
                other.specialization == specialization) &&
            (identical(other.yearsOfExperience, yearsOfExperience) ||
                other.yearsOfExperience == yearsOfExperience) &&
            (identical(other.consultationFee, consultationFee) ||
                other.consultationFee == consultationFee) &&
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
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            const DeepCollectionEquality().equals(
              other._availability,
              _availability,
            ) &&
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
    email,
    fullName,
    phoneNumber,
    role,
    profileImageUrl,
    city,
    preferredLanguage,
    dateOfBirth,
    const DeepCollectionEquality().hash(_legalInterests),
    barCouncilNumber,
    specialization,
    yearsOfExperience,
    consultationFee,
    bio,
    const DeepCollectionEquality().hash(_education),
    const DeepCollectionEquality().hash(_barAffiliations),
    const DeepCollectionEquality().hash(_languages),
    isVerified,
    rating,
    reviewCount,
    const DeepCollectionEquality().hash(_availability),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(this);
  }
}

abstract class _User implements User {
  const factory _User({
    required final String id,
    required final String email,
    required final String fullName,
    required final String phoneNumber,
    required final UserRole role,
    final String? profileImageUrl,
    final String? city,
    final String? preferredLanguage,
    final DateTime? dateOfBirth,
    final List<String>? legalInterests,
    final String? barCouncilNumber,
    final String? specialization,
    final int? yearsOfExperience,
    final double? consultationFee,
    final String? bio,
    final List<String>? education,
    final List<String>? barAffiliations,
    final List<String>? languages,
    final bool? isVerified,
    final double? rating,
    final int? reviewCount,
    final Map<String, dynamic>? availability,
    final DateTime? createdAt,
    final DateTime? updatedAt,
  }) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  String get id;
  @override
  String get email;
  @override
  String get fullName;
  @override
  String get phoneNumber;
  @override
  UserRole get role;
  @override
  String? get profileImageUrl;
  @override
  String? get city;
  @override
  String? get preferredLanguage;
  @override
  DateTime? get dateOfBirth;
  @override
  List<String>? get legalInterests; // Lawyer specific fields
  @override
  String? get barCouncilNumber;
  @override
  String? get specialization;
  @override
  int? get yearsOfExperience;
  @override
  double? get consultationFee;
  @override
  String? get bio;
  @override
  List<String>? get education;
  @override
  List<String>? get barAffiliations;
  @override
  List<String>? get languages;
  @override
  bool? get isVerified;
  @override
  double? get rating;
  @override
  int? get reviewCount;
  @override
  Map<String, dynamic>? get availability;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
