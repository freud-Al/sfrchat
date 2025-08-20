import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'friend_request.g.dart';

@JsonSerializable(explicitToJson: true)
class FriendRequest {
  final int id;
  @JsonKey(name: 'sender_id')
  final int senderId;
  @JsonKey(name: 'recipient_id')
  final int recipientId;
  final String? message;
  final String status; // pending | accepted | rejected | cancelled
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Optional embedded sender & recipient
  final User? sender;
  final User? recipient;

  FriendRequest({
    required this.id,
    required this.senderId,
    required this.recipientId,
    this.message,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.sender,
    this.recipient,
  });

  factory FriendRequest.fromJson(Map<String, dynamic> json) =>
      _$FriendRequestFromJson(json);
  Map<String, dynamic> toJson() => _$FriendRequestToJson(this);
}
