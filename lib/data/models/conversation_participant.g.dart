// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_participant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationParticipant _$ConversationParticipantFromJson(
  Map<String, dynamic> json,
) => ConversationParticipant(
  id: (json['id'] as num).toInt(),
  conversationId: (json['conversation_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  role: json['role'] as String,
  joinedAt: DateTime.parse(json['joined_at'] as String),
  lastReadMessageId: (json['last_read_message_id'] as num?)?.toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  user:
      json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
  conversation:
      json['conversation'] == null
          ? null
          : Conversation.fromJson(json['conversation'] as Map<String, dynamic>),
  lastReadMessage:
      json['last_read_message'] == null
          ? null
          : Message.fromJson(json['last_read_message'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConversationParticipantToJson(
  ConversationParticipant instance,
) => <String, dynamic>{
  'id': instance.id,
  'conversation_id': instance.conversationId,
  'user_id': instance.userId,
  'role': instance.role,
  'joined_at': instance.joinedAt.toIso8601String(),
  'last_read_message_id': instance.lastReadMessageId,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'user': instance.user?.toJson(),
  'conversation': instance.conversation?.toJson(),
  'last_read_message': instance.lastReadMessage?.toJson(),
};
