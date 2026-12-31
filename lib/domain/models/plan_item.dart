import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'plan_item.freezed.dart';
part 'plan_item.g.dart';

@freezed
class PlanItem with _$PlanItem {
  const factory PlanItem({
    required String id,
    required String topicId,
    required int dayOfWeek, // 0 = Mon .. 6 = Sun
    TimeOfDay? suggestedTime,
    String? note,
    required PlanStatus status,
    DateTime? postedAt,
  }) = _PlanItem;

  factory PlanItem.fromJson(Map<String, dynamic> json) =>
      _$PlanItemFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();
}
