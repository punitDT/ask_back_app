import 'package:flutter/material.dart';

enum SubscriptionTier { free, pro }

extension SubscriptionTierExtension on SubscriptionTier {
  String get displayName {
    switch (this) {
      case SubscriptionTier.free:
        return 'Free';
      case SubscriptionTier.pro:
        return 'PRO';
    }
  }
}

class UserProfile {
  final String name;
  final SubscriptionTier tier;
  final String memberSince;
  final List<String> preferredLanguages;
  final ThemeMode themeMode;

  UserProfile({
    required this.name,
    required this.tier,
    required this.memberSince,
    required this.preferredLanguages,
    required this.themeMode,
  });

  UserProfile copyWith({
    String? name,
    SubscriptionTier? tier,
    String? memberSince,
    List<String>? preferredLanguages,
    ThemeMode? themeMode,
  }) {
    return UserProfile(
      name: name ?? this.name,
      tier: tier ?? this.tier,
      memberSince: memberSince ?? this.memberSince,
      preferredLanguages: preferredLanguages ?? this.preferredLanguages,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}