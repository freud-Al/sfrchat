import 'package:json_annotation/json_annotation.dart';
import 'user.dart';
import 'message.dart';

part 'message_read_status.g.dart';

@JsonSerializable(explicitToJson: true)
class MessageReadStatus {
  final int id;

  @JsonKey(name: 'message_id')
  final int messageId;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Optional nested objects from API
  final User? user;
  final Message? message;

  MessageReadStatus({
    required this.id,
    required this.messageId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.message,
  });

  factory MessageReadStatus.fromJson(Map<String, dynamic> json) =>
      _$MessageReadStatusFromJson(json);

  Map<String, dynamic> toJson() => _$MessageReadStatusToJson(this);
}
