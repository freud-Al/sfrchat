// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Message _$MessageFromJson(Map<String, dynamic> json) => Message(
  id: (json['id'] as num).toInt(),
  conversationId: (json['conversation_id'] as num).toInt(),
  senderId: (json['sender_id'] as num).toInt(),
  content: json['content'] as String?,
  attachments: json['attachments'] as List<dynamic>?,
  replyTo: (json['reply_to'] as num?)?.toInt(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  deletedAt:
      json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
  isEdited: json['is_edited'] as bool? ?? false,
  editedAt:
      json['edited_at'] == null
          ? null
          : DateTime.parse(json['edited_at'] as String),
  previousVersions:
      (json['previous_versions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
  delivered: json['delivered'] as bool? ?? false,
  readByUserIds:
      (json['read_by_user_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
  sender:
      json['sender'] == null
          ? null
          : User.fromJson(json['sender'] as Map<String, dynamic>),
  conversation:
      json['conversation'] == null
          ? null
          : Conversation.fromJson(json['conversation'] as Map<String, dynamic>),
  replyMessage:
      json['replyMessage'] == null
          ? null
          : Message.fromJson(json['replyMessage'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MessageToJson(Message instance) => <String, dynamic>{
  'id': instance.id,
  'conversation_id': instance.conversationId,
  'sender_id': instance.senderId,
  'content': instance.content,
  'attachments': instance.attachments,
  'reply_to': instance.replyTo,
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
  'deleted_at': instance.deletedAt?.toIso8601String(),
  'is_edited': instance.isEdited,
  'edited_at': instance.editedAt?.toIso8601String(),
  'previous_versions': instance.previousVersions,
  'delivered': instance.delivered,
  'read_by_user_ids': instance.readByUserIds,
  'sender': instance.sender?.toJson(),
  'conversation': instance.conversation?.toJson(),
  'replyMessage': instance.replyMessage?.toJson(),
};
