import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'connected_account.freezed.dart';
part 'connected_account.g.dart';

@freezed
class ConnectedAccount with _$ConnectedAccount {
  const factory ConnectedAccount({
    required String id,
    required String platform, // instagram, youtube, tiktok
    required String username,
    required bool connected,
    DateTime? connectedAt,
  }) = _ConnectedAccount;

  factory ConnectedAccount.fromJson(Map<String, dynamic> json) =>
      _$ConnectedAccountFromJson(json);
}
