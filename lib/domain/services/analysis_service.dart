import 'package:ask_back_app/domain/models/raw_comment.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:ask_back_app/domain/models/analysis_run.dart';
import 'package:ask_back_app/core/utils/spam_heuristics.dart';
import 'package:uuid/uuid.dart';

class AnalysisService {
  final Uuid _uuid = Uuid();

  /// Parse pasted comments text into RawComment objects
  List<RawComment> parseComments(String pastedText) {
    final lines = pastedText.split('\n').where((line) => line.isNotEmpty).toList();
    return lines.map((line) => RawComment(
      id: _uuid.v4(),
      author: '',
      text: line,
    )).toList();
  }

  /// Apply spam heuristics to filter out spam comments
  List<RawComment> filterSpam(List<RawComment> comments) {
    return comments.where((comment) {
      return !SpamHeuristics.isSpam(comment.text);
    }).toList();
  }

  /// Naive language detection based on the spec rules:
  /// - Devanagari → hi
  /// - mixed Latin+Hindi words → hinglish
  /// - else en
  Language detectLanguage(String text) {
    final lower = text.toLowerCase();

    // Check for Devanagari (Hindi script)
    if (_hasDevanagari(lower)) return Language.hi;

    // Check for mixed Latin+Hindi words (hinglish heuristics)
    if (_hasHinglishIndicators(lower)) return Language.hinglish;

    return Language.en;
  }

  bool _hasDevanagari(String text) {
    for (int i = 0; i < text.length; i++) {
      var code = text.codeUnitAt(i);
      // Devanagari range: 0x0900–0x097F
      if (0x0900 <= code && code <= 0x097F) return true;
    }
    return false;
  }

  bool _hasHinglishIndicators(String text) {
    // Mixed Latin + Hindi words heuristic
    // Simple check: contains both Latin letters and Devanagari
    final hasLatin = _hasLatin(text);
    final hasDevanagari = _hasDevanagari(text);
    return hasLatin && hasDevanagari;
  }

  bool _hasLatin(String text) {
    return RegExp(r'[a-zA-Z]').hasMatch(text);
  }

  /// Cluster comments into TopicIdeas based on keyword groups
  /// As specified: food/recipe, goa/itinerary/travel, workout/gym/beginner
  List<TopicIdea> clusterTopics(List<RawComment> comments) {
    final groups = _groupByCategory(comments);

    return groups.entries.map((entry) {
      final commentsInGroup = entry.value;
      final category = entry.key;
      final askCount = commentsInGroup.length;

      // Generate 2 hooks from comment patterns
      final hooks = _generateHooks(commentsInGroup);

      // Generate timed script
      final script = _generateScript(category, commentsInGroup);

      // Generate captions per language
      final languagesFound = _detectLanguages(commentsInGroup);
      final captions = <Language, String>{};
      for (final lang in languagesFound) {
        captions[lang] = _generateCaption(category, hooks[0] ?? '');
      }

      // Source post ID is optional for pasted comments
      final sourcePostId = '';

      return TopicIdea(
        id: _uuid.v4(),
        name: _topicName(category),
        category: category,
        askCount: askCount,
        sampleCommentIds: commentsInGroup.map((c) => c.id).toList(),
        hooks: hooks,
        script: script,
        captions: captions,
        sourcePostId: sourcePostId,
        createdAt: DateTime.now(),
      );
    }).toList();
  }

  Map<String, List<RawComment>> _groupByCategory(List<RawComment> comments) {
    final groups = <String, List<RawComment>>{
      'food/recipe': [],
      'travel/itinerary': [],
      'fitness/workout': [],
    };

    for (final comment in comments) {
      final lower = comment.text.toLowerCase();
      if (_isFoodRelated(lower)) {
        groups['food/recipe']!.add(comment);
      } else if (_isTravelRelated(lower)) {
        groups['travel/itinerary']!.add(comment);
      } else if (_isFitnessRelated(lower)) {
        groups['fitness/workout']!.add(comment);
      } else {
        // Default fallback - add to first group
        groups['food/recipe']!.add(comment);
      }
    }

    return groups;
  }

  bool _isFoodRelated(String text) {
    final foodKeywords = [
      'recipe', 'food', 'meal', 'cook', 'ingredients', 'hungry', 'eat', 'dish',
      'paneer', 'curry', 'spice', 'oil', 'butter', 'masala'
    ];
    return foodKeywords.any((k) => text.contains(k));
  }

  bool _isTravelRelated(String text) {
    final travelKeywords = [
      'goa', 'travel', 'itinerary', 'trip', 'visit', 'journey', 'place',
      'stay', 'beach', 'mountain', 'hill', 'destination'
    ];
    return travelKeywords.any((k) => text.contains(k));
  }

  bool _isFitnessRelated(String text) {
    final fitnessKeywords = [
      'workout', 'gym', 'exercise', 'fit', 'beginner', 'days', 'days a week',
      'routine', 'equipment', 'muscle', 'training'
    ];
    return fitnessKeywords.any((k) => text.contains(k));
  }

  List<String> _generateHooks(List<RawComment> comments) {
    if (comments.isEmpty) return ['', ''];

    final first = comments.first.text;
    final second = comments.length > 1 ? comments[1].text : '';

    // Generate two distinct hooks based on the most common patterns
    if (_isFoodRelated(first.toLowerCase())) {
      return [
        'You keep asking for the recipe. Here it is!',
        'Busy weeknight? This is done before the rice.',
      ];
    } else if (_isTravelRelated(first.toLowerCase())) {
      return [
        'Where should I go next?',
        'Here’s a quick guide to the area.',
      ];
    } else if (_isFitnessRelated(first.toLowerCase())) {
      return [
        'Is this beginner friendly?',
        'How many days a week should I do this?',
      ];
    }

    return ['', ''];
  }

  String _generateScript(String category, List<RawComment> comments) {
    if (comments.isEmpty) return '';

    final hook = comments.first.text;
    return '''0-3s: Say the hook — "$hook"
3-8s: Show the main topic
8-20s: Key steps or details
20-28s: Summary or call to action
28-30s: Save this for later''';
  }

  String _topicName(String category) {
    switch (category) {
      case 'food/recipe':
        return '15-min weeknight dinner';
      case 'travel/itinerary':
        return 'Goa 3-day itinerary';
      case 'fitness/workout':
        return 'Beginner home workout';
      default:
        return 'New topic';
    }
  }

  List<Language> _detectLanguages(List<RawComment> comments) {
    final languages = <Language>{};
    for (final comment in comments) {
      languages.add(detectLanguage(comment.text));
    }
    return languages.toList();
  }

  /// Save the analysis run and topics
  AnalysisRun saveAnalysisRun(List<TopicIdea> topics, int commentsScanned, int spamRemoved) {
    return AnalysisRun(
      id: _uuid.v4(),
      ranAt: DateTime.now(),
      commentsScanned: commentsScanned,
      spamRemoved: spamRemoved,
      topicCount: topics.length,
      languagesFound: topics.expand((t) => t.captions.keys).toList(),
      topicIds: topics.map((t) => t.id).toList(),
    );
  }
}
