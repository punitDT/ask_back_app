class RawComment {
  final String id;
  final String text;
  final String author;
  final String platform; // instagram, youtube, tiktok
  final String language; // en, hi, hinglish

  RawComment({
    required this.id,
    required this.text,
    required this.author,
    required this.platform,
    required this.language,
  });

  RawComment copyWith({
    String? id,
    String? text,
    String? author,
    String? platform,
    String? language,
  }) {
    return RawComment(
      id: id ?? this.id,
      text: text ?? this.text,
      author: author ?? this.author,
      platform: platform ?? this.platform,
      language: language ?? this.language,
    );
  }
}