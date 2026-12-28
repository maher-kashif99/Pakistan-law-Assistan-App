import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:ui';
import 'lawyer.dart';

part 'case.freezed.dart';
part 'case.g.dart';

Lawyer? _lawyerFromJson(Map<String, dynamic>? json) {
  if (json == null) return null;
  return Lawyer.fromJson(json);
}

Map<String, dynamic>? _lawyerToJson(Lawyer? lawyer) {
  if (lawyer == null) return null;
  return lawyer.toJson();
}

@freezed
abstract class Case with _$Case {
  const factory Case({
    required String id,
    required String caseNumber,
    required String title,
    required CaseType type,
    required CaseStatus status,
    required String clientId,
    String? lawyerId,
    @JsonKey(fromJson: _lawyerFromJson, toJson: _lawyerToJson) Lawyer? lawyer,
    String? court,
    String? city,
    String? description,
    String? opposingParty,
    DateTime? filingDate,
    DateTime? nextHearingDate,
    DateTime? closedDate,
    PriorityLevel? priority,
    List<CaseDocument>? documents,
    List<CaseHearing>? hearings,
    List<CaseNote>? notes,
    List<CaseTask>? tasks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Case;

  factory Case.fromJson(Map<String, dynamic> json) => _$CaseFromJson(json);
}

enum CaseType {
  @JsonValue('civil')
  civil,
  @JsonValue('criminal')
  criminal,
  @JsonValue('family')
  family,
  @JsonValue('property')
  property,
  @JsonValue('tax')
  tax,
  @JsonValue('corporate')
  corporate,
  @JsonValue('labour')
  labour,
  @JsonValue('constitutional')
  constitutional,
  @JsonValue('cyber_crime')
  cyberCrime,
  @JsonValue('other')
  other,
}

extension CaseTypeExtension on CaseType {
  String get displayName {
    switch (this) {
      case CaseType.civil:
        return 'Civil';
      case CaseType.criminal:
        return 'Criminal';
      case CaseType.family:
        return 'Family';
      case CaseType.property:
        return 'Property';
      case CaseType.tax:
        return 'Tax';
      case CaseType.corporate:
        return 'Corporate';
      case CaseType.labour:
        return 'Labour';
      case CaseType.constitutional:
        return 'Constitutional';
      case CaseType.cyberCrime:
        return 'Cyber Crime';
      case CaseType.other:
        return 'Other';
    }
  }

  String get iconName {
    switch (this) {
      case CaseType.civil:
        return 'gavel';
      case CaseType.criminal:
        return 'shield';
      case CaseType.family:
        return 'home';
      case CaseType.property:
        return 'apartment';
      case CaseType.tax:
        return 'receipt';
      case CaseType.corporate:
        return 'business';
      case CaseType.labour:
        return 'work';
      case CaseType.constitutional:
        return 'balance';
      case CaseType.cyberCrime:
        return 'computer';
      case CaseType.other:
        return 'folder';
    }
  }
}

enum CaseStatus {
  @JsonValue('active')
  active,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('documents_pending')
  documentsPending,
  @JsonValue('awaiting_hearing')
  awaitingHearing,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('on_hold')
  onHold,
}

extension CaseStatusExtension on CaseStatus {
  String get displayName {
    switch (this) {
      case CaseStatus.active:
        return 'Active';
      case CaseStatus.inProgress:
        return 'In Progress';
      case CaseStatus.documentsPending:
        return 'Documents Pending';
      case CaseStatus.awaitingHearing:
        return 'Awaiting Hearing';
      case CaseStatus.completed:
        return 'Completed';
      case CaseStatus.cancelled:
        return 'Cancelled';
      case CaseStatus.onHold:
        return 'On Hold';
    }
  }

  Color get color {
    switch (this) {
      case CaseStatus.active:
        return const Color(0xFF0284C7); // info
      case CaseStatus.inProgress:
        return const Color(0xFF0284C7); // info
      case CaseStatus.documentsPending:
        return const Color(0xFFD97706); // warning
      case CaseStatus.awaitingHearing:
        return const Color(0xFF7C3AED); // purple
      case CaseStatus.completed:
        return const Color(0xFF059669); // success
      case CaseStatus.cancelled:
        return const Color(0xFFDC2626); // error
      case CaseStatus.onHold:
        return const Color(0xFF64748B); // grey
    }
  }

  String get badgeColorName {
    switch (this) {
      case CaseStatus.active:
        return 'inProgress';
      case CaseStatus.inProgress:
        return 'inProgress';
      case CaseStatus.documentsPending:
        return 'documentsPending';
      case CaseStatus.awaitingHearing:
        return 'awaitingHearing';
      case CaseStatus.completed:
        return 'completed';
      case CaseStatus.cancelled:
        return 'cancelled';
      case CaseStatus.onHold:
        return 'onHold';
    }
  }
}

enum PriorityLevel {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('urgent')
  urgent,
}

extension PriorityLevelExtension on PriorityLevel {
  String get displayName {
    switch (this) {
      case PriorityLevel.low:
        return 'Low';
      case PriorityLevel.medium:
        return 'Medium';
      case PriorityLevel.high:
        return 'High';
      case PriorityLevel.urgent:
        return 'Urgent';
    }
  }
}

@freezed
abstract class CaseDocument with _$CaseDocument {
  const factory CaseDocument({
    required String id,
    required String caseId,
    required String name,
    required String fileUrl,
    required DocumentType type,
    required String uploadedBy,
    required DateTime uploadedAt,
    required int fileSize,
    String? mimeType,
    String? description,
    List<String>? tags,
  }) = _CaseDocument;

  factory CaseDocument.fromJson(Map<String, dynamic> json) => _$CaseDocumentFromJson(json);
}

enum DocumentType {
  @JsonValue('evidence')
  evidence,
  @JsonValue('court_order')
  courtOrder,
  @JsonValue('notice')
  notice,
  @JsonValue('agreement')
  agreement,
  @JsonValue('affidavit')
  affidavit,
  @JsonValue('power_of_attorney')
  powerOfAttorney,
  @JsonValue('legal_notice')
  legalNotice,
  @JsonValue('contract')
  contract,
  @JsonValue('will')
  will,
  @JsonValue('other')
  other,
}

extension DocumentTypeExtension on DocumentType {
  String get displayName {
    switch (this) {
      case DocumentType.evidence:
        return 'Evidence';
      case DocumentType.courtOrder:
        return 'Court Order';
      case DocumentType.notice:
        return 'Notice';
      case DocumentType.agreement:
        return 'Agreement';
      case DocumentType.affidavit:
        return 'Affidavit';
      case DocumentType.powerOfAttorney:
        return 'Power of Attorney';
      case DocumentType.legalNotice:
        return 'Legal Notice';
      case DocumentType.contract:
        return 'Contract';
      case DocumentType.will:
        return 'Will & Testament';
      case DocumentType.other:
        return 'Other';
    }
  }

  String get iconName {
    switch (this) {
      case DocumentType.evidence:
        return 'photo_library';
      case DocumentType.courtOrder:
        return 'description';
      case DocumentType.notice:
        return 'notifications';
      case DocumentType.agreement:
        return 'handshake';
      case DocumentType.affidavit:
        return 'article';
      case DocumentType.powerOfAttorney:
        return 'assignment_ind';
      case DocumentType.legalNotice:
        return 'mail';
      case DocumentType.contract:
        return 'description';
      case DocumentType.will:
        return 'menu_book';
      case DocumentType.other:
        return 'insert_drive_file';
    }
  }
}

@freezed
abstract class CaseHearing with _$CaseHearing {
  const factory CaseHearing({
    required String id,
    required String caseId,
    required DateTime date,
    required String court,
    required String judge,
    String? outcome,
    String? notes,
    HearingStatus? status,
    DateTime? createdAt,
  }) = _CaseHearing;

  factory CaseHearing.fromJson(Map<String, dynamic> json) => _$CaseHearingFromJson(json);
}

enum HearingStatus {
  @JsonValue('scheduled')
  scheduled,
  @JsonValue('completed')
  completed,
  @JsonValue('adjourned')
  adjourned,
  @JsonValue('cancelled')
  cancelled,
}

@freezed
abstract class CaseNote with _$CaseNote {
  const factory CaseNote({
    required String id,
    required String caseId,
    required String authorId,
    required String authorName,
    required String content,
    DateTime? createdAt,
  }) = _CaseNote;

  factory CaseNote.fromJson(Map<String, dynamic> json) => _$CaseNoteFromJson(json);
}

@freezed
abstract class CaseTask with _$CaseTask {
  const factory CaseTask({
    required String id,
    required String caseId,
    required String title,
    String? description,
    required TaskStatus status,
    String? assignedTo,
    DateTime? dueDate,
    DateTime? completedAt,
    DateTime? createdAt,
  }) = _CaseTask;

  factory CaseTask.fromJson(Map<String, dynamic> json) => _$CaseTaskFromJson(json);
}

enum TaskStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
}