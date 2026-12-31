import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'raw_comment.freezed.dart';
part 'raw_comment.g.dart';

@freezed
class RawComment with _$RawComment {
  const factory RawComment({
    required String id,
    String? postId,
    required String author,
    required String text,
    Language? detectedLanguage,
    bool isSpam = false,
    String? spamReason,
    DateTime? commentedAt,
  }) = _RawComment;

  factory RawComment.fromJson(Map<String, dynamic> json) =>
      _$RawCommentFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();
}
