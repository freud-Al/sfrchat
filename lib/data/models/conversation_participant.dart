import 'package:json_annotation/json_annotation.dart';
import 'user.dart';
import 'conversation.dart';
import 'message.dart';

part 'conversation_participant.g.dart';

@JsonSerializable(explicitToJson: true)
class ConversationParticipant {
  final int id;

  @JsonKey(name: 'conversation_id')
  final int conversationId;

  @JsonKey(name: 'user_id')
  final int userId;

  final String role;

  @JsonKey(name: 'joined_at')
  final DateTime joinedAt;

  @JsonKey(name: 'last_read_message_id')
  final int? lastReadMessageId;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Optionally included by backend when eager loading
  final User? user;
  final Conversation? conversation;

  @JsonKey(name: 'last_read_message')
  final Message? lastReadMessage;

  ConversationParticipant({
    required this.id,
    required this.conversationId,
    required this.userId,
    required this.role,
    required this.joinedAt,
    this.lastReadMessageId,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.conversation,
    this.lastReadMessage,
  });

  factory ConversationParticipant.fromJson(Map<String, dynamic> json) =>
      _$ConversationParticipantFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationParticipantToJson(this);
}
