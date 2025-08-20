import 'package:json_annotation/json_annotation.dart';
import 'user.dart';

part 'conversation.g.dart';

@JsonSerializable(explicitToJson: true)
class Conversation {
  final int id;
  final String type; // direct | group | channel
  final String? name;
  final String? description;
  final String? avatar;

  @JsonKey(name: 'created_by')
  final int createdBy;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;

  /// Optionally embed creator info if the API includes it
  final User? creator;

  Conversation({
    required this.id,
    required this.type,
    this.name,
    this.description,
    this.avatar,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.creator,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) =>
      _$ConversationFromJson(json);

  Map<String, dynamic> toJson() => _$ConversationToJson(this);
}
