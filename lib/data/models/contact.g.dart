// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Contact _$ContactFromJson(Map<String, dynamic> json) => Contact(
  id: (json['id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  contactUserId: (json['contact_user_id'] as num).toInt(),
  nickname: json['nickname'] as String?,
  addedAt: DateTime.parse(json['added_at'] as String),
  contactUser:
      json['contactUser'] == null
          ? null
          : User.fromJson(json['contactUser'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ContactToJson(Contact instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'contact_user_id': instance.contactUserId,
  'nickname': instance.nickname,
  'added_at': instance.addedAt.toIso8601String(),
  'contactUser': instance.contactUser?.toJson(),
};
