import 'package:ask_back_app/domain/models/raw_comment.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:ask_back_app/domain/models/plan_item.dart';

/// Parses raw comments, filters spam, detects language, and generates topic ideas.
class AnalysisService {
  /// Analyze comments and generate topic ideas
  static List<TopicIdea> analyzeComments(List<RawComment> comments) {
    // Filter out spam comments
    final filtered = _filterSpam(comments);

    // Detect languages
    final langDist = _detectLanguages(filtered);

    // Cluster comments into topics
    final clusters = _clusterComments(filtered);

    // Generate topic ideas from clusters
    return _generateIdeas(clusters, langDist);
  }

  /// Filter spam heuristics - remove empty comments and URLs
  static List<RawComment> _filterSpam(List<RawComment> comments) {
    return comments.where((comment) {
      final text = comment.text.trim();
      if (text.isEmpty) return false;
      if (text.startsWith('http') || text.startsWith('www')) return false;
      return true;
    }).toList();
  }

  /// Detect language of comments (naive detection)
  static Map<String, int> _detectLanguages(List<RawComment> comments) {
    final langCounts = <String, int>{};

    for (final comment in comments) {
      final detected = _detectLanguage(comment.text);
      langCounts[detected] = (langCounts[detected] ?? 0) + 1;
    }

    return langCounts;
  }

  /// Naive language detection: Devanagari → Hindi; mixed Latin+Hindi → Hinglish; else English
  static String _detectLanguage(String text) {
    final hasDevanagari = RegExp(r'[\u0900-\u097F]').hasMatch(text);
    final hasLatin = RegExp(r'[a-zA-Z]').hasMatch(text);
    if (hasDevanagari && hasLatin) {
      return 'hinglish';
    } else if (hasDevanagari) {
      return 'hi';
    }
    return 'en';
  }

  /// Cluster comments into topics based on keywords
  static List<List<RawComment>> _clusterComments(List<RawComment> comments) {
    // Use a temporary map to group comments by topic
    final topicGroups = <String, List<RawComment>>{};

    for (final comment in comments) {
      final textLower = comment.text.toLowerCase();
      String? topicKey;

      if (textLower.contains('recipe') ||
          textLower.contains('dinner') ||
          textLower.contains('food') ||
          textLower.contains('cook')) {
        topicKey = 'dinner';
      } else if (textLower.contains('goa') ||
          textLower.contains('beach') ||
          textLower.contains('travel') ||
          textLower.contains('itinerary')) {
        topicKey = 'goa';
      } else if (textLower.contains('gym') ||
          textLower.contains('workout') ||
          textLower.contains('exercise') ||
          textLower.contains('fitness')) {
        topicKey = 'workout';
      }

      if (topicKey != null) {
        topicGroups.putIfAbsent(topicKey, () => []).add(comment);
      } else {
        // Unassigned comments go into a general group
        topicGroups.putIfAbsent('general', () => []).add(comment);
      }
    }

    return topicGroups.values.toList();
  }

  /// Generate topic ideas from clusters
  static List<TopicIdea> _generateIdeas(
      List<List<RawComment>> clusters, Map<String, int> langDist) {
    final ideas = <TopicIdea>[];

    final topicNames = [
      '15-Minute Weeknight Dinner',
      'Goa 3-Day Itinerary',
      'Beginner Home Workout',
    ];

    final sampleHooks = [
      ['Recipe please 🙏', 'which city is this?', 'gym routine share karo'],
      ['Dreaming of Goa?', 'Sun, sand, and...', "Don't miss this!"],
      ['Gym routine share karo', 'No equipment needed', 'Feel the burn'],
    ];

    final sampleScripts = [
      ['Heat oil in a pan...', 'Add vegetables...', 'Serve hot with rice.'],
      ['Day 1: Beach time...', 'Day 2: Old Goa exploration...', 'Day 3: Night market fun...'],
      ['Warm up for 5 minutes...', 'Squats: 3 sets of 12...', 'Cool down and stretch.'],
    ];

    final sampleCaptions = [
      ['Dinner in 15 minutes! 🍽️', 'Quick and tasty weeknight meal.'],
      ['Your ultimate Goa guide! 🌴', '3 days of paradise.'],
      ['Get fit at home! 💪', 'Beginner-friendly workout.'],
    ];

    final sampleAskCounts = [12, 8, 15];

    final sampleCategories = ['Dinner', 'Travel', 'Fitness'];

    /// Convert language string to Language enum
    Language _languageFromString(String lang) {
      switch (lang) {
        case 'hi':
          return Language.hi;
        case 'hinglish':
          return Language.hinglish;
        default:
          return Language.en;
      }
    }

    for (int i = 0; i < clusters.length && i < topicNames.length; i++) {
      final cluster = clusters[i];
      if (cluster.isEmpty) continue;

      final primaryLang = langDist.isNotEmpty
          ? _languageFromString(langDist.entries.first.key)
          : Language.en;

      ideas.add(TopicIdea(
        name: topicNames[i],
        hooks: List<String>.from(sampleHooks[i]),
        scripts: List<String>.from(sampleScripts[i]),
        captions: List<String>.from(sampleCaptions[i]),
        askCount: sampleAskCounts[i],
        category: sampleCategories[i],
        language: primaryLang,
      ));
    }

    return ideas;
  }
}