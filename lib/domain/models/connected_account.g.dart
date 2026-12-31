// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connected_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConnectedAccountImpl _$$ConnectedAccountImplFromJson(
        Map<String, dynamic> json) =>
    _$ConnectedAccountImpl(
      id: json['id'] as String,
      platform: json['platform'] as String,
      username: json['username'] as String,
      connected: json['connected'] as bool,
      connectedAt: json['connectedAt'] == null
          ? null
          : DateTime.parse(json['connectedAt'] as String),
    );

Map<String, dynamic> _$$ConnectedAccountImplToJson(
        _$ConnectedAccountImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'platform': instance.platform,
      'username': instance.username,
      'connected': instance.connected,
      'connectedAt': instance.connectedAt?.toIso8601String(),
    };
