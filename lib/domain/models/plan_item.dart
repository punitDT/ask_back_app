class PlanItem {
  final String day;
  final String focus;
  final String bestTime;
  final bool isPosted;

  PlanItem({
    required this.day,
    required this.focus,
    required this.bestTime,
    required this.isPosted,
  });

  PlanItem copyWith({
    String? day,
    String? focus,
    String? bestTime,
    bool? isPosted,
  }) {
    return PlanItem(
      day: day ?? this.day,
      focus: focus ?? this.focus,
      bestTime: bestTime ?? this.bestTime,
      isPosted: isPosted ?? this.isPosted,
    );
  }
}