// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_read_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageReadStatus _$MessageReadStatusFromJson(Map<String, dynamic> json) =>
    MessageReadStatus(
      id: (json['id'] as num).toInt(),
      messageId: (json['message_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user:
          json['user'] == null
              ? null
              : User.fromJson(json['user'] as Map<String, dynamic>),
      message:
          json['message'] == null
              ? null
              : Message.fromJson(json['message'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MessageReadStatusToJson(MessageReadStatus instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message_id': instance.messageId,
      'user_id': instance.userId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'user': instance.user?.toJson(),
      'message': instance.message?.toJson(),
    };
