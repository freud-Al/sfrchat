import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'contact.g.dart';

@JsonSerializable(explicitToJson: true)
class Contact {
  final int id;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'contact_user_id')
  final int contactUserId;

  final String? nickname;

  @JsonKey(name: 'added_at')
  final DateTime addedAt;

  /// This will hold extra info if the backend eager-loads the user
  final User? contactUser;

  Contact({
    required this.id,
    required this.userId,
    required this.contactUserId,
    this.nickname,
    required this.addedAt,
    this.contactUser,
  });

  factory Contact.fromJson(Map<String, dynamic> json) =>
      _$ContactFromJson(json);

  Map<String, dynamic> toJson() => _$ContactToJson(this);
}
