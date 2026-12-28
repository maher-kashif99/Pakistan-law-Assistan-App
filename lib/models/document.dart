import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:ui';

part 'document.freezed.dart';
part 'document.g.dart';

@freezed
abstract class LegalDocument with _$LegalDocument {
  const factory LegalDocument({
    required String id,
    required String userId,
    required String title,
    required DocumentTemplateType type,
    required DocumentStatus status,
    required Map<String, dynamic> formData,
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
  }) = _LegalDocument;

  factory LegalDocument.fromJson(Map<String, dynamic> json) => _$LegalDocumentFromJson(json);
}

enum DocumentTemplateType {
  @JsonValue('affidavit')
  affidavit,
  @JsonValue('power_of_attorney')
  powerOfAttorney,
  @JsonValue('legal_notice')
  legalNotice,
  @JsonValue('contract_agreement')
  contractAgreement,
  @JsonValue('will_testament')
  willTestament,
  @JsonValue('rent_agreement')
  rentAgreement,
  @JsonValue('sale_deed')
  saleDeed,
  @JsonValue('gift_deed')
  giftDeed,
  @JsonValue('partnership_deed')
  partnershipDeed,
  @JsonValue('nda')
  nda,
  @JsonValue('employment_contract')
  employmentContract,
  @JsonValue('loan_agreement')
  loanAgreement,
  @JsonValue('promissory_note')
  promissoryNote,
  @JsonValue('other')
  other,
}

extension DocumentTemplateTypeExtension on DocumentTemplateType {
  String get displayName {
    switch (this) {
      case DocumentTemplateType.affidavit:
        return 'Affidavit';
      case DocumentTemplateType.powerOfAttorney:
        return 'Power of Attorney';
      case DocumentTemplateType.legalNotice:
        return 'Legal Notice';
      case DocumentTemplateType.contractAgreement:
        return 'Contract Agreement';
      case DocumentTemplateType.willTestament:
        return 'Will & Testament';
      case DocumentTemplateType.rentAgreement:
        return 'Rent Agreement';
      case DocumentTemplateType.saleDeed:
        return 'Sale Deed';
      case DocumentTemplateType.giftDeed:
        return 'Gift Deed';
      case DocumentTemplateType.partnershipDeed:
        return 'Partnership Deed';
      case DocumentTemplateType.nda:
        return 'Non-Disclosure Agreement';
      case DocumentTemplateType.employmentContract:
        return 'Employment Contract';
      case DocumentTemplateType.loanAgreement:
        return 'Loan Agreement';
      case DocumentTemplateType.promissoryNote:
        return 'Promissory Note';
      case DocumentTemplateType.other:
        return 'Other';
    }
  }

  String get description {
    switch (this) {
      case DocumentTemplateType.affidavit:
        return 'A written statement confirmed by oath';
      case DocumentTemplateType.powerOfAttorney:
        return 'Authorize someone to act on your behalf';
      case DocumentTemplateType.legalNotice:
        return 'Formal notice for legal proceedings';
      case DocumentTemplateType.contractAgreement:
        return 'General contract between parties';
      case DocumentTemplateType.willTestament:
        return 'Distribution of assets after death';
      case DocumentTemplateType.rentAgreement:
        return 'Tenancy agreement for property rental';
      case DocumentTemplateType.saleDeed:
        return 'Property ownership transfer document';
      case DocumentTemplateType.giftDeed:
        return 'Transfer property as a gift';
      case DocumentTemplateType.partnershipDeed:
        return 'Business partnership terms';
      case DocumentTemplateType.nda:
        return 'Confidentiality agreement';
      case DocumentTemplateType.employmentContract:
        return 'Employee-employer agreement';
      case DocumentTemplateType.loanAgreement:
        return 'Money lending terms';
      case DocumentTemplateType.promissoryNote:
        return 'Promise to pay a sum of money';
      case DocumentTemplateType.other:
        return 'Custom document type';
    }
  }

  String get category {
    switch (this) {
      case DocumentTemplateType.affidavit:
      case DocumentTemplateType.powerOfAttorney:
      case DocumentTemplateType.legalNotice:
        return 'Court';
      case DocumentTemplateType.contractAgreement:
      case DocumentTemplateType.nda:
      case DocumentTemplateType.employmentContract:
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote:
      case DocumentTemplateType.partnershipDeed:
        return 'Business';
      case DocumentTemplateType.willTestament:
        return 'Personal';
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed:
        return 'Property';
      case DocumentTemplateType.other:
        return 'Other';
    }
  }

  String get iconName {
    switch (this) {
      case DocumentTemplateType.affidavit:
        return 'article';
      case DocumentTemplateType.powerOfAttorney:
        return 'assignment_ind';
      case DocumentTemplateType.legalNotice:
        return 'mail';
      case DocumentTemplateType.contractAgreement:
        return 'description';
      case DocumentTemplateType.willTestament:
        return 'menu_book';
      case DocumentTemplateType.rentAgreement:
      case DocumentTemplateType.saleDeed:
      case DocumentTemplateType.giftDeed:
        return 'home';
      case DocumentTemplateType.partnershipDeed:
        return 'handshake';
      case DocumentTemplateType.nda:
        return 'security';
      case DocumentTemplateType.employmentContract:
        return 'work';
      case DocumentTemplateType.loanAgreement:
      case DocumentTemplateType.promissoryNote:
        return 'attach_money';
      case DocumentTemplateType.other:
        return 'insert_drive_file';
    }
  }
}

enum DocumentStatus {
  @JsonValue('draft')
  draft,
  @JsonValue('generated')
  generated,
  @JsonValue('finalized')
  finalized,
  @JsonValue('sent_for_review')
  sentForReview,
  @JsonValue('reviewed')
  reviewed,
  @JsonValue('signed')
  signed,
  @JsonValue('archived')
  archived,
}

extension DocumentStatusExtension on DocumentStatus {
  String get displayName {
    switch (this) {
      case DocumentStatus.draft:
        return 'Draft';
      case DocumentStatus.generated:
        return 'Generated';
      case DocumentStatus.finalized:
        return 'Finalized';
      case DocumentStatus.sentForReview:
        return 'Sent for Review';
      case DocumentStatus.reviewed:
        return 'Reviewed';
      case DocumentStatus.signed:
        return 'Signed';
      case DocumentStatus.archived:
        return 'Archived';
    }
  }

  Color get color {
    switch (this) {
      case DocumentStatus.draft:
        return const Color(0xFF64748B);
      case DocumentStatus.generated:
        return const Color(0xFF0284C7);
      case DocumentStatus.finalized:
        return const Color(0xFF059669);
      case DocumentStatus.sentForReview:
        return const Color(0xFFD97706);
      case DocumentStatus.reviewed:
        return const Color(0xFF7C3AED);
      case DocumentStatus.signed:
        return const Color(0xFF059669);
      case DocumentStatus.archived:
        return const Color(0xFF94A3B8);
    }
  }
}

@freezed
abstract class DocumentClause with _$DocumentClause {
  const factory DocumentClause({
    required String id,
    required String title,
    required String content,
    required bool isRequired,
    @Default(false) bool isAiSuggested,
    String? riskLevel,
    String? suggestion,
  }) = _DocumentClause;

  factory DocumentClause.fromJson(Map<String, dynamic> json) => _$DocumentClauseFromJson(json);
}

@freezed
abstract class DocumentAnalysis with _$DocumentAnalysis {
  const factory DocumentAnalysis({
    required String documentId,
    required String summary,
    required List<String> keyParties,
    required List<String> keyDates,
    required List<String> obligations,
    required List<RiskFlag> risks,
    required List<String> missingClauses,
    required List<String> suggestedImprovements,
    DateTime? analyzedAt,
  }) = _DocumentAnalysis;

  factory DocumentAnalysis.fromJson(Map<String, dynamic> json) => _$DocumentAnalysisFromJson(json);
}

@freezed
abstract class RiskFlag with _$RiskFlag {
  const factory RiskFlag({
    required String id,
    required String title,
    required String description,
    required RiskLevel level,
    String? clauseReference,
    String? recommendation,
  }) = _RiskFlag;

  factory RiskFlag.fromJson(Map<String, dynamic> json) => _$RiskFlagFromJson(json);
}

enum RiskLevel {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('critical')
  critical,
}

extension RiskLevelExtension on RiskLevel {
  String get displayName {
    switch (this) {
      case RiskLevel.low:
        return 'Low';
      case RiskLevel.medium:
        return 'Medium';
      case RiskLevel.high:
        return 'High';
      case RiskLevel.critical:
        return 'Critical';
    }
  }

  Color get color {
    switch (this) {
      case RiskLevel.low:
        return const Color(0xFF059669);
      case RiskLevel.medium:
        return const Color(0xFFD97706);
      case RiskLevel.high:
        return const Color(0xFFF97316);
      case RiskLevel.critical:
        return const Color(0xFFDC2626);
    }
  }
}