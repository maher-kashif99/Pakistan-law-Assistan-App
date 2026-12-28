import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'chat.freezed.dart';
part 'chat.g.dart';

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required String conversationId,
    required String senderId,
    required String senderName,
    String? senderImageUrl,
    required MessageType type,
    required String content,
    String? fileUrl,
    String? fileName,
    int? fileSize,
    String? mimeType,
    Duration? voiceDuration,
    required MessageStatus status,
    DateTime? sentAt,
    DateTime? deliveredAt,
    DateTime? readAt,
    String? replyToMessageId,
    Map<String, dynamic>? metadata,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);
}

enum MessageType {
  @JsonValue('text')
  text,
  @JsonValue('image')
  image,
  @JsonValue('file')
  file,
  @JsonValue('voice')
  voice,
  @JsonValue('system')
  system,
}

enum MessageStatus {
  @JsonValue('sending')
  sending,
  @JsonValue('sent')
  sent,
  @JsonValue('delivered')
  delivered,
  @JsonValue('read')
  read,
  @JsonValue('failed')
  failed,
}

@freezed
abstract class Conversation with _$Conversation {
  const factory Conversation({
    required String id,
    required List<String> participantIds,
    required List<ConversationParticipant> participants,
    ChatMessage? lastMessage,
    @Default(0) int unreadCount,
    String? caseId,
    String? appointmentId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Conversation;

  factory Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);
}

@freezed
abstract class ConversationParticipant with _$ConversationParticipant {
  const factory ConversationParticipant({
    required String userId,
    required String name,
    String? imageUrl,
    required UserRole role,
    @Default(false) bool isOnline,
    DateTime? lastSeen,
  }) = _ConversationParticipant;

  factory ConversationParticipant.fromJson(Map<String, dynamic> json) => _$ConversationParticipantFromJson(json);
}

@freezed
abstract class TypingIndicator with _$TypingIndicator {
  const factory TypingIndicator({
    required String conversationId,
    required String userId,
    required String userName,
    required bool isTyping,
  }) = _TypingIndicator;

  factory TypingIndicator.fromJson(Map<String, dynamic> json) => _$TypingIndicatorFromJson(json);
}