import 'package:json_annotation/json_annotation.dart';
import 'user.dart';
import 'message.dart';

part 'message_reaction.g.dart';

@JsonSerializable(explicitToJson: true)
class MessageReaction {
  final int id;

  @JsonKey(name: 'message_id')
  final int messageId;

  @JsonKey(name: 'user_id')
  final int userId;

  final String emoji;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Optionally included by backend when eager-loading
  final User? user;
  final Message? message;

  MessageReaction({
    required this.id,
    required this.messageId,
    required this.userId,
    required this.emoji,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.message,
  });

  factory MessageReaction.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionFromJson(json);

  Map<String, dynamic> toJson() => _$MessageReactionToJson(this);
}
