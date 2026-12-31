enum Language { en, hi, hinglish }

extension LanguageExtension on Language {
  String get displayName {
    switch (this) {
      case Language.en:
        return 'EN';
      case Language.hi:
        return 'Hindi';
      case Language.hinglish:
        return 'Hinglish';
    }
  }
}

class TopicIdea {
  final String name;
  final List<String> hooks;
  final List<String> scripts;
  final List<String> captions;
  final int askCount;
  final String category;
  final Language language;

  TopicIdea({
    required this.name,
    required this.hooks,
    required this.scripts,
    required this.captions,
    required this.askCount,
    required this.category,
    required this.language,
  });

  TopicIdea copyWith({
    String? name,
    List<String>? hooks,
    List<String>? scripts,
    List<String>? captions,
    int? askCount,
    String? category,
    Language? language,
  }) {
    return TopicIdea(
      name: name ?? this.name,
      hooks: hooks ?? this.hooks,
      scripts: scripts ?? this.scripts,
      captions: captions ?? this.captions,
      askCount: askCount ?? this.askCount,
      category: category ?? this.category,
      language: language ?? this.language,
    );
  }
}