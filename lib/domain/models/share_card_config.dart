import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'share_card_config.freezed.dart';
part 'share_card_config.g.dart';

@freezed
class ShareCardConfig with _$ShareCardConfig {
  const factory ShareCardConfig({
    required String topicId,
    required int colorIndex, // violet / coral / ink
  }) = _ShareCardConfig;

  factory ShareCardConfig.fromJson(Map<String, dynamic> json) =>
      _$ShareCardConfigFromJson(json);

  static const _uuid = Uuid;
  String get generatedId => _uuid.v4();
}
