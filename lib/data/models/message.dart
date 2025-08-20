import 'package:json_annotation/json_annotation.dart';
import 'user.dart';
import 'conversation.dart';

part 'message.g.dart';

@JsonSerializable(explicitToJson: true)
class Message {
  final int id;

  @JsonKey(name: 'conversation_id')
  final int conversationId;

  @JsonKey(name: 'sender_id')
  final int senderId;

  final String? content;

  /// Laravel saves JSON, Flutter reads it as List<String> or List<dynamic>
  final List<dynamic>? attachments;

  @JsonKey(name: 'reply_to')
  final int? replyTo;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  @JsonKey(name: 'deleted_at')
  final DateTime? deletedAt;

  /// Edit tracking
  @JsonKey(name: 'is_edited')
  final bool isEdited;

  @JsonKey(name: 'edited_at')
  final DateTime? editedAt;

  @JsonKey(name: 'previous_versions')
  final List<String>? previousVersions;

  /// Delivery status
  final bool delivered;

  /// Read receipts
  @JsonKey(name: 'read_by_user_ids')
  final List<int>? readByUserIds;

  /// Optional nested objects (eager-loaded from API)
  final User? sender;
  final Conversation? conversation;
  final Message? replyMessage;

  Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    this.content,
    this.attachments,
    this.replyTo,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.isEdited = false,
    this.editedAt,
    this.previousVersions,
    this.delivered = false,
    this.readByUserIds,
    this.sender,
    this.conversation,
    this.replyMessage,
  });

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);

  Map<String, dynamic> toJson() => _$MessageToJson(this);
}
