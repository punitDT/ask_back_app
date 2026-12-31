import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'topic_idea.freezed.dart';
part 'topic_idea.g.dart';

@freezed
class TopicIdea with _$TopicIdea {
  const factory TopicIdea({
    required String id,
    required String name,
    required String category, // Food | Travel | Fitness | Other
    required int askCount,
    required List<String> sampleCommentIds,
    required List<String> hooks,
    required String script,
    required Map<Language, String> captions,
    required String sourcePostId,
    required DateTime createdAt,
    bool savedToPlan = false,
  }) = _TopicIdea;

  factory TopicIdea.fromJson(Map<String, dynamic> json) =>
      _$TopicIdeaFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();

  List<String> get categoryOptions => ['Food', 'Travel', 'Fitness', 'Other'];
}
