import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'collab_link.freezed.dart';
part 'collab_link.g.dart';

@freezed
class CollabLink with _$CollabLink {
  const factory CollabLink({
    required String id,
    required String topicId,
    required String token,
    required DateTime expiresAt,
    required String access, // view_only
  }) = _CollabLink;

  factory CollabLink.fromJson(Map<String, dynamic> json) =>
      _$CollabLinkFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
