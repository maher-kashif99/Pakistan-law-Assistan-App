import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'lawyer.freezed.dart';
part 'lawyer.g.dart';

@freezed
abstract class Lawyer with _$Lawyer {
  const factory Lawyer({
    required String id,
    required User user,
    required String specialization,
    required int yearsOfExperience,
    required double consultationFee,
    required double rating,
    required int reviewCount,
    required bool isVerified,
    required bool isAvailable,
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
  }) = _Lawyer;

  factory Lawyer.fromJson(Map<String, dynamic> json) => _$LawyerFromJson(json);
}

extension LawyerExtension on Lawyer {
  String get name => user.fullName;
  String get designation => specialization;
}

@freezed
abstract class LawyerSearchFilters with _$LawyerSearchFilters {
  const factory LawyerSearchFilters({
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
  }) = _LawyerSearchFilters;

  factory LawyerSearchFilters.fromJson(Map<String, dynamic> json) =>
      _$LawyerSearchFiltersFromJson(json);
}

@freezed
abstract class LawyerReview with _$LawyerReview {
  const factory LawyerReview({
    required String id,
    required String lawyerId,
    required String clientId,
    required String clientName,
    String? clientImageUrl,
    required int rating,
    required String comment,
    List<String>? tags,
    @Default(false) bool isAnonymous,
    DateTime? createdAt,
  }) = _LawyerReview;

  factory LawyerReview.fromJson(Map<String, dynamic> json) =>
      _$LawyerReviewFromJson(json);
}
