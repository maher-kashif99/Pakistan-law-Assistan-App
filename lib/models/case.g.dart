// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'case.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CaseImpl _$$CaseImplFromJson(Map<String, dynamic> json) => _$CaseImpl(
  id: json['id'] as String,
  caseNumber: json['caseNumber'] as String,
  title: json['title'] as String,
  type: $enumDecode(_$CaseTypeEnumMap, json['type']),
  status: $enumDecode(_$CaseStatusEnumMap, json['status']),
  clientId: json['clientId'] as String,
  lawyerId: json['lawyerId'] as String?,
  lawyer: _lawyerFromJson(json['lawyer'] as Map<String, dynamic>?),
  court: json['court'] as String?,
  city: json['city'] as String?,
  description: json['description'] as String?,
  opposingParty: json['opposingParty'] as String?,
  filingDate: json['filingDate'] == null
      ? null
      : DateTime.parse(json['filingDate'] as String),
  nextHearingDate: json['nextHearingDate'] == null
      ? null
      : DateTime.parse(json['nextHearingDate'] as String),
  closedDate: json['closedDate'] == null
      ? null
      : DateTime.parse(json['closedDate'] as String),
  priority: $enumDecodeNullable(_$PriorityLevelEnumMap, json['priority']),
  documents: (json['documents'] as List<dynamic>?)
      ?.map((e) => CaseDocument.fromJson(e as Map<String, dynamic>))
      .toList(),
  hearings: (json['hearings'] as List<dynamic>?)
      ?.map((e) => CaseHearing.fromJson(e as Map<String, dynamic>))
      .toList(),
  notes: (json['notes'] as List<dynamic>?)
      ?.map((e) => CaseNote.fromJson(e as Map<String, dynamic>))
      .toList(),
  tasks: (json['tasks'] as List<dynamic>?)
      ?.map((e) => CaseTask.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$$CaseImplToJson(_$CaseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseNumber': instance.caseNumber,
      'title': instance.title,
      'type': _$CaseTypeEnumMap[instance.type]!,
      'status': _$CaseStatusEnumMap[instance.status]!,
      'clientId': instance.clientId,
      'lawyerId': instance.lawyerId,
      'lawyer': _lawyerToJson(instance.lawyer),
      'court': instance.court,
      'city': instance.city,
      'description': instance.description,
      'opposingParty': instance.opposingParty,
      'filingDate': instance.filingDate?.toIso8601String(),
      'nextHearingDate': instance.nextHearingDate?.toIso8601String(),
      'closedDate': instance.closedDate?.toIso8601String(),
      'priority': _$PriorityLevelEnumMap[instance.priority],
      'documents': instance.documents,
      'hearings': instance.hearings,
      'notes': instance.notes,
      'tasks': instance.tasks,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$CaseTypeEnumMap = {
  CaseType.civil: 'civil',
  CaseType.criminal: 'criminal',
  CaseType.family: 'family',
  CaseType.property: 'property',
  CaseType.tax: 'tax',
  CaseType.corporate: 'corporate',
  CaseType.labour: 'labour',
  CaseType.constitutional: 'constitutional',
  CaseType.cyberCrime: 'cyber_crime',
  CaseType.other: 'other',
};

const _$CaseStatusEnumMap = {
  CaseStatus.active: 'active',
  CaseStatus.inProgress: 'in_progress',
  CaseStatus.documentsPending: 'documents_pending',
  CaseStatus.awaitingHearing: 'awaiting_hearing',
  CaseStatus.completed: 'completed',
  CaseStatus.cancelled: 'cancelled',
  CaseStatus.onHold: 'on_hold',
};

const _$PriorityLevelEnumMap = {
  PriorityLevel.low: 'low',
  PriorityLevel.medium: 'medium',
  PriorityLevel.high: 'high',
  PriorityLevel.urgent: 'urgent',
};

_$CaseDocumentImpl _$$CaseDocumentImplFromJson(Map<String, dynamic> json) =>
    _$CaseDocumentImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      name: json['name'] as String,
      fileUrl: json['fileUrl'] as String,
      type: $enumDecode(_$DocumentTypeEnumMap, json['type']),
      uploadedBy: json['uploadedBy'] as String,
      uploadedAt: DateTime.parse(json['uploadedAt'] as String),
      fileSize: (json['fileSize'] as num).toInt(),
      mimeType: json['mimeType'] as String?,
      description: json['description'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$CaseDocumentImplToJson(_$CaseDocumentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'name': instance.name,
      'fileUrl': instance.fileUrl,
      'type': _$DocumentTypeEnumMap[instance.type]!,
      'uploadedBy': instance.uploadedBy,
      'uploadedAt': instance.uploadedAt.toIso8601String(),
      'fileSize': instance.fileSize,
      'mimeType': instance.mimeType,
      'description': instance.description,
      'tags': instance.tags,
    };

const _$DocumentTypeEnumMap = {
  DocumentType.evidence: 'evidence',
  DocumentType.courtOrder: 'court_order',
  DocumentType.notice: 'notice',
  DocumentType.agreement: 'agreement',
  DocumentType.affidavit: 'affidavit',
  DocumentType.powerOfAttorney: 'power_of_attorney',
  DocumentType.legalNotice: 'legal_notice',
  DocumentType.contract: 'contract',
  DocumentType.will: 'will',
  DocumentType.other: 'other',
};

_$CaseHearingImpl _$$CaseHearingImplFromJson(Map<String, dynamic> json) =>
    _$CaseHearingImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      date: DateTime.parse(json['date'] as String),
      court: json['court'] as String,
      judge: json['judge'] as String,
      outcome: json['outcome'] as String?,
      notes: json['notes'] as String?,
      status: $enumDecodeNullable(_$HearingStatusEnumMap, json['status']),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$CaseHearingImplToJson(_$CaseHearingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'date': instance.date.toIso8601String(),
      'court': instance.court,
      'judge': instance.judge,
      'outcome': instance.outcome,
      'notes': instance.notes,
      'status': _$HearingStatusEnumMap[instance.status],
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$HearingStatusEnumMap = {
  HearingStatus.scheduled: 'scheduled',
  HearingStatus.completed: 'completed',
  HearingStatus.adjourned: 'adjourned',
  HearingStatus.cancelled: 'cancelled',
};

_$CaseNoteImpl _$$CaseNoteImplFromJson(Map<String, dynamic> json) =>
    _$CaseNoteImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      authorId: json['authorId'] as String,
      authorName: json['authorName'] as String,
      content: json['content'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$CaseNoteImplToJson(_$CaseNoteImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'authorId': instance.authorId,
      'authorName': instance.authorName,
      'content': instance.content,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_$CaseTaskImpl _$$CaseTaskImplFromJson(Map<String, dynamic> json) =>
    _$CaseTaskImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      status: $enumDecode(_$TaskStatusEnumMap, json['status']),
      assignedTo: json['assignedTo'] as String?,
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$CaseTaskImplToJson(_$CaseTaskImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'title': instance.title,
      'description': instance.description,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'assignedTo': instance.assignedTo,
      'dueDate': instance.dueDate?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$TaskStatusEnumMap = {
  TaskStatus.pending: 'pending',
  TaskStatus.inProgress: 'in_progress',
  TaskStatus.completed: 'completed',
  TaskStatus.cancelled: 'cancelled',
};
