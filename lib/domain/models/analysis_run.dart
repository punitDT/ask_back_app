import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'analysis_run.freezed.dart';
part 'analysis_run.g.dart';

@freezed
class AnalysisRun with _$AnalysisRun {
  const factory AnalysisRun({
    required String id,
    required DateTime ranAt,
    required int commentsScanned,
    required int spamRemoved,
    required int topicCount,
    required List<Language> languagesFound,
    required List<String> topicIds,
  }) = _AnalysisRun;

  factory AnalysisRun.fromJson(Map<String, dynamic> json) =>
      _$AnalysisRunFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();
}
