import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'post_ref.freezed.dart';
part 'post_ref.g.dart';

@freezed
class PostRef with _$PostRef {
  const factory PostRef({
    required String id,
    Platform? platform,
    String? url,
    required String title,
    DateTime? publishedAt,
  }) = _PostRef;

  factory PostRef.fromJson(Map<String, dynamic> json) =>
      _$PostRefFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();
}
