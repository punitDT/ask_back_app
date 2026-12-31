// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collab_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CollabLinkImpl _$$CollabLinkImplFromJson(Map<String, dynamic> json) =>
    _$CollabLinkImpl(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      token: json['token'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      access: json['access'] as String,
    );

Map<String, dynamic> _$$CollabLinkImplToJson(_$CollabLinkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'token': instance.token,
      'expiresAt': instance.expiresAt.toIso8601String(),
      'access': instance.access,
    };
