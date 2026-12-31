import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:async/async.dart';

abstract class TopicRepository {
  Future<List<TopicIdea>> getAll();
  Future<void> upsert(TopicIdea topic);
  Future<TopicIdea> getById(String id);
  Future<void> delete(String id);
}

class LocalTopicRepository implements TopicRepository {
  // TODO: Implement Hive box operations
  // This abstracts local storage so Firebase can swap in later

  @override
  Future<List<TopicIdea>> getAll() async {
    // Placeholder: return seeded data until Hive is integrated
    return [];
  }

  @override
  Future<void> upsert(TopicIdea topic) async {
    // Placeholder
  }

  @override
  Future<TopicIdea> getById(String id) async {
    return TopicIda();
  }

  @override
  Future<void> delete(String id) async {
    // Placeholder
  }
}
