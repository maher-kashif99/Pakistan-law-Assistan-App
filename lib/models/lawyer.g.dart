// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lawyer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LawyerImpl _$$LawyerImplFromJson(Map<String, dynamic> json) => _$LawyerImpl(
  id: json['id'] as String,
  user: User.fromJson(json['user'] as Map<String, dynamic>),
  specialization: json['specialization'] as String,
  yearsOfExperience: (json['yearsOfExperience'] as num).toInt(),
  consultationFee: (json['consultationFee'] as num).toDouble(),
  rating: (json['rating'] as num).toDouble(),
  reviewCount: (json['reviewCount'] as num).toInt(),
  isVerified: json['isVerified'] as bool,
  isAvailable: json['isAvailable'] as bool,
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
  practiceAreas: (json['practiceAreas'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  availability: json['availability'] as Map<String, dynamic>?,
  officeAddress: json['officeAddress'] as String?,
  city: json['city'] as String?,
  courtJurisdiction: json['courtJurisdiction'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$LawyerImplToJson(_$LawyerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'specialization': instance.specialization,
      'yearsOfExperience': instance.yearsOfExperience,
      'consultationFee': instance.consultationFee,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'isVerified': instance.isVerified,
      'isAvailable': instance.isAvailable,
      'bio': instance.bio,
      'education': instance.education,
      'barAffiliations': instance.barAffiliations,
      'languages': instance.languages,
      'practiceAreas': instance.practiceAreas,
      'availability': instance.availability,
      'officeAddress': instance.officeAddress,
      'city': instance.city,
      'courtJurisdiction': instance.courtJurisdiction,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$LawyerSearchFiltersImpl _$$LawyerSearchFiltersImplFromJson(
  Map<String, dynamic> json,
) => _$LawyerSearchFiltersImpl(
  query: json['query'] as String?,
  city: json['city'] as String?,
  specialization: json['specialization'] as String?,
  minExperience: (json['minExperience'] as num?)?.toInt(),
  maxExperience: (json['maxExperience'] as num?)?.toInt(),
  minRating: (json['minRating'] as num?)?.toDouble(),
  minFee: (json['minFee'] as num?)?.toDouble(),
  maxFee: (json['maxFee'] as num?)?.toDouble(),
  languages: (json['languages'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  isVerified: json['isVerified'] as bool?,
  isAvailable: json['isAvailable'] as bool?,
  sortBy: json['sortBy'] as String?,
  sortAscending: json['sortAscending'] as bool?,
);

Map<String, dynamic> _$$LawyerSearchFiltersImplToJson(
  _$LawyerSearchFiltersImpl instance,
) => <String, dynamic>{
  'query': instance.query,
  'city': instance.city,
  'specialization': instance.specialization,
  'minExperience': instance.minExperience,
  'maxExperience': instance.maxExperience,
  'minRating': instance.minRating,
  'minFee': instance.minFee,
  'maxFee': instance.maxFee,
  'languages': instance.languages,
  'isVerified': instance.isVerified,
  'isAvailable': instance.isAvailable,
  'sortBy': instance.sortBy,
  'sortAscending': instance.sortAscending,
};

_$LawyerReviewImpl _$$LawyerReviewImplFromJson(Map<String, dynamic> json) =>
    _$LawyerReviewImpl(
      id: json['id'] as String,
      lawyerId: json['lawyerId'] as String,
      clientId: json['clientId'] as String,
      clientName: json['clientName'] as String,
      clientImageUrl: json['clientImageUrl'] as String?,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      isAnonymous: json['isAnonymous'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$LawyerReviewImplToJson(_$LawyerReviewImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lawyerId': instance.lawyerId,
      'clientId': instance.clientId,
      'clientName': instance.clientName,
      'clientImageUrl': instance.clientImageUrl,
      'rating': instance.rating,
      'comment': instance.comment,
      'tags': instance.tags,
      'isAnonymous': instance.isAnonymous,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
