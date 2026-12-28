import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String fullName,
    required String phoneNumber,
    required UserRole role,
    String? profileImageUrl,
    String? city,
    String? preferredLanguage,
    DateTime? dateOfBirth,
    List<String>? legalInterests,
    // Lawyer specific fields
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
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

enum UserRole {
  @JsonValue('customer')
  customer,
  @JsonValue('lawyer')
  lawyer,
  @JsonValue('admin')
  admin,
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.customer:
        return 'Client';
      case UserRole.lawyer:
        return 'Lawyer';
      case UserRole.admin:
        return 'Admin';
    }
  }

  String get routeName {
    switch (this) {
      case UserRole.customer:
        return 'customer';
      case UserRole.lawyer:
        return 'lawyer';
      case UserRole.admin:
        return 'admin';
    }
  }
}