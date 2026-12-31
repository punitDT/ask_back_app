import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String name,
    required String handle,
    String? email,
    String? focusTags,
    bool isPro = false,
    SubscriptionTier tier = SubscriptionTier.free,
    bool remindersEnabled = false,
    ThemeMode themeMode = ThemeMode.system,
    List<Language> outputLanguages = const [Language.en, Language.hi],
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  String getFormattedCreatedAt() {
    return '${createdAt?.day}/${createdAt?.month}/${createdAt?.year}';
  }

  static const _uuid = Uuid();
  String getUuid() => _uuid.v4();
}

@freezed
enum SubscriptionTier with _$SubscriptionTier {
  const factory SubscriptionTier.free();
  const factory SubscriptionTier.monthly();
  const factory SubscriptionTier.yearly();
}

@freezed
enum Language with _$Language {
  const factory Language.en();
  const factory Language.hi();
  const factory Language.hinglish();
  const factory Language.ta();
  const factory Language.other();
}

@freezed
enum Platform with _$Platform {
  const factory Platform.instagram();
  const factory Platform.youtube();
  const factory Platform.tiktok();
}

@freezed
enum PlanStatus with _$PlanStatus {
  const factory PlanStatus.scheduled();
  const factory PlanStatus.posted();
  const factory PlanStatus.skipped();
}

@freezed
enum ThemeMode with _$ThemeMode {
  const factory ThemeMode.system();
  const factory ThemeMode.light();
  const factory ThemeMode.dark();
}
