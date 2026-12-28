// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LegalDocumentImpl _$$LegalDocumentImplFromJson(Map<String, dynamic> json) =>
    _$LegalDocumentImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      type: $enumDecode(_$DocumentTemplateTypeEnumMap, json['type']),
      status: $enumDecode(_$DocumentStatusEnumMap, json['status']),
      formData: json['formData'] as Map<String, dynamic>,
      generatedContent: json['generatedContent'] as String?,
      fileUrl: json['fileUrl'] as String?,
      fileName: json['fileName'] as String?,
      fileSize: (json['fileSize'] as num?)?.toInt(),
      language: json['language'] as String?,
      tone: json['tone'] as String?,
      clauses: (json['clauses'] as List<dynamic>?)
          ?.map((e) => DocumentClause.fromJson(e as Map<String, dynamic>))
          .toList(),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      finalizedAt: json['finalizedAt'] == null
          ? null
          : DateTime.parse(json['finalizedAt'] as String),
    );

Map<String, dynamic> _$$LegalDocumentImplToJson(_$LegalDocumentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'type': _$DocumentTemplateTypeEnumMap[instance.type]!,
      'status': _$DocumentStatusEnumMap[instance.status]!,
      'formData': instance.formData,
      'generatedContent': instance.generatedContent,
      'fileUrl': instance.fileUrl,
      'fileName': instance.fileName,
      'fileSize': instance.fileSize,
      'language': instance.language,
      'tone': instance.tone,
      'clauses': instance.clauses,
      'tags': instance.tags,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'finalizedAt': instance.finalizedAt?.toIso8601String(),
    };

const _$DocumentTemplateTypeEnumMap = {
  DocumentTemplateType.affidavit: 'affidavit',
  DocumentTemplateType.powerOfAttorney: 'power_of_attorney',
  DocumentTemplateType.legalNotice: 'legal_notice',
  DocumentTemplateType.contractAgreement: 'contract_agreement',
  DocumentTemplateType.willTestament: 'will_testament',
  DocumentTemplateType.rentAgreement: 'rent_agreement',
  DocumentTemplateType.saleDeed: 'sale_deed',
  DocumentTemplateType.giftDeed: 'gift_deed',
  DocumentTemplateType.partnershipDeed: 'partnership_deed',
  DocumentTemplateType.nda: 'nda',
  DocumentTemplateType.employmentContract: 'employment_contract',
  DocumentTemplateType.loanAgreement: 'loan_agreement',
  DocumentTemplateType.promissoryNote: 'promissory_note',
  DocumentTemplateType.other: 'other',
};

const _$DocumentStatusEnumMap = {
  DocumentStatus.draft: 'draft',
  DocumentStatus.generated: 'generated',
  DocumentStatus.finalized: 'finalized',
  DocumentStatus.sentForReview: 'sent_for_review',
  DocumentStatus.reviewed: 'reviewed',
  DocumentStatus.signed: 'signed',
  DocumentStatus.archived: 'archived',
};

_$DocumentClauseImpl _$$DocumentClauseImplFromJson(Map<String, dynamic> json) =>
    _$DocumentClauseImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      isRequired: json['isRequired'] as bool,
      isAiSuggested: json['isAiSuggested'] as bool? ?? false,
      riskLevel: json['riskLevel'] as String?,
      suggestion: json['suggestion'] as String?,
    );

Map<String, dynamic> _$$DocumentClauseImplToJson(
  _$DocumentClauseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'content': instance.content,
  'isRequired': instance.isRequired,
  'isAiSuggested': instance.isAiSuggested,
  'riskLevel': instance.riskLevel,
  'suggestion': instance.suggestion,
};

_$DocumentAnalysisImpl _$$DocumentAnalysisImplFromJson(
  Map<String, dynamic> json,
) => _$DocumentAnalysisImpl(
  documentId: json['documentId'] as String,
  summary: json['summary'] as String,
  keyParties: (json['keyParties'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  keyDates: (json['keyDates'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  obligations: (json['obligations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  risks: (json['risks'] as List<dynamic>)
      .map((e) => RiskFlag.fromJson(e as Map<String, dynamic>))
      .toList(),
  missingClauses: (json['missingClauses'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  suggestedImprovements: (json['suggestedImprovements'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  analyzedAt: json['analyzedAt'] == null
      ? null
      : DateTime.parse(json['analyzedAt'] as String),
);

Map<String, dynamic> _$$DocumentAnalysisImplToJson(
  _$DocumentAnalysisImpl instance,
) => <String, dynamic>{
  'documentId': instance.documentId,
  'summary': instance.summary,
  'keyParties': instance.keyParties,
  'keyDates': instance.keyDates,
  'obligations': instance.obligations,
  'risks': instance.risks,
  'missingClauses': instance.missingClauses,
  'suggestedImprovements': instance.suggestedImprovements,
  'analyzedAt': instance.analyzedAt?.toIso8601String(),
};

_$RiskFlagImpl _$$RiskFlagImplFromJson(Map<String, dynamic> json) =>
    _$RiskFlagImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      level: $enumDecode(_$RiskLevelEnumMap, json['level']),
      clauseReference: json['clauseReference'] as String?,
      recommendation: json['recommendation'] as String?,
    );

Map<String, dynamic> _$$RiskFlagImplToJson(_$RiskFlagImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'level': _$RiskLevelEnumMap[instance.level]!,
      'clauseReference': instance.clauseReference,
      'recommendation': instance.recommendation,
    };

const _$RiskLevelEnumMap = {
  RiskLevel.low: 'low',
  RiskLevel.medium: 'medium',
  RiskLevel.high: 'high',
  RiskLevel.critical: 'critical',
};
