/// Spam heuristic rules as specified in the product doc.
/// Promo/crypto/follow-for-follow/emoji-only comments are flagged as spam.
class SpamHeuristics {
  /// Returns true if the comment looks like spam based on simple heuristics.
  static bool isSpam(String text) {
    if (text.isEmpty) return true;

    final lower = text.toLowerCase();

    // Promo patterns
    if (_has(lower, ['promo', 'ad', 'sponsored', 'link', 'buy', 'shop'])) return true;

    // Crypto patterns
    if (_has(lower, ['bitcoin', 'crypto', 'eth', 'usdt', 'usdcoin', 'ico'])) return true;

    // Follow-for-follow patterns
    if (_has(lower, ['follow', 'follower', 'follow-back', 'f4f', 'follow4follow'])) return true;

    // Emoji-only (more than 2/3 emoji characters)
    final emojiCount = _emojiCount(lower);
    final letterCount = _letterCount(lower);
    if (letterCount > 0 && emojiCount / (emojiCount + letterCount) > 0.67) return true;

    return false;
  }

  static bool _has(String text, List<String> keywords) {
    return keywords.any((k) => text.contains('${k}'));
  }

  static int _emojiCount(String text) {
    int count = 0;
    for (var i = 0; i < text.length; i++) {
      var codeUnit = text.codeUnitAt(i);
      if (0x1F600 <= codeUnit && codeUnit <= 0x1F64F) count++; // emoticons
      else if (0x1F300 <= codeUnit && codeUnit <= 0x1F5FF) count++; // misc symbols and pictographs
      else if (0x1F680 <= codeUnit && codeUnit <= 0x1F6FF) count++; // transport and map
      else if (0x2600 <= codeUnit && codeUnit <= 0x26FF) count++; // misc symbols
      else if (0x2700 <= codeUnit && codeUnit <= 0x27BF) count++; // Dingbats
    }
    return count;
  }

  static int _letterCount(String text) {
    int count = 0;
    for (var i = 0; i < text.length; i++) {
      var c = text[i];
      if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')) count++;
    }
    return count;
  }
}
