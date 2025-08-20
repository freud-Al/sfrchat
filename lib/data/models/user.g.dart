// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  email: json['email'] as String,
  bio: json['bio'] as String?,
  profilePicture: json['profile_picture'] as String?,
  online: json['online'] as bool? ?? false,
  lastSeen:
      json['last_seen'] == null
          ? null
          : DateTime.parse(json['last_seen'] as String),
  blockedUserIds:
      (json['blocked_user_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
  lastSeenVisibility: json['last_seen_visibility'] as String? ?? "everyone",
  profileVisibility: json['profile_visibility'] as String? ?? "public",
  emailVerified: json['email_verified'] as bool? ?? false,
  phoneVerified: json['phone_verified'] as bool? ?? false,
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'bio': instance.bio,
  'profile_picture': instance.profilePicture,
  'online': instance.online,
  'last_seen': instance.lastSeen?.toIso8601String(),
  'blocked_user_ids': instance.blockedUserIds,
  'last_seen_visibility': instance.lastSeenVisibility,
  'profile_visibility': instance.profileVisibility,
  'email_verified': instance.emailVerified,
  'phone_verified': instance.phoneVerified,
};
