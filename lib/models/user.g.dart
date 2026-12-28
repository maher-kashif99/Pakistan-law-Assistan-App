// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String,
  phoneNumber: json['phoneNumber'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  profileImageUrl: json['profileImageUrl'] as String?,
  city: json['city'] as String?,
  preferredLanguage: json['preferredLanguage'] as String?,
  dateOfBirth: json['dateOfBirth'] == null
      ? null
      : DateTime.parse(json['dateOfBirth'] as String),
  legalInterests: (json['legalInterests'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  barCouncilNumber: json['barCouncilNumber'] as String?,
  specialization: json['specialization'] as String?,
  yearsOfExperience: (json['yearsOfExperience'] as num?)?.toInt(),
  consultationFee: (json['consultationFee'] as num?)?.toDouble(),
  bio: json['bio'] as String?,
  education: (json['education'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  barAffiliations: (json['barAffiliations'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  isVerified: json['isVerified'] as bool?,
  rating: (json['rating'] as num?)?.toDouble(),
  reviewCount: (json['reviewCount'] as num?)?.toInt(),
  availability: json['availability'] as Map<String, dynamic>?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'fullName': instance.fullName,
      'phoneNumber': instance.phoneNumber,
      'role': _$UserRoleEnumMap[instance.role]!,
      'profileImageUrl': instance.profileImageUrl,
      'city': instance.city,
      'preferredLanguage': instance.preferredLanguage,
      'dateOfBirth': instance.dateOfBirth?.toIso8601String(),
      'legalInterests': instance.legalInterests,
      'barCouncilNumber': instance.barCouncilNumber,
      'specialization': instance.specialization,
      'yearsOfExperience': instance.yearsOfExperience,
      'consultationFee': instance.consultationFee,
      'bio': instance.bio,
      'education': instance.education,
      'barAffiliations': instance.barAffiliations,
      'languages': instance.languages,
      'isVerified': instance.isVerified,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'availability': instance.availability,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$UserRoleEnumMap = {
  UserRole.customer: 'customer',
  UserRole.lawyer: 'lawyer',
  UserRole.admin: 'admin',
};
