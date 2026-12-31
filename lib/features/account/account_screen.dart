import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/user_profile.dart';

class AccountScreen extends ConsumerWidget {
  // Sample user profile per spec
  final UserProfile _userProfile = UserProfile(
    name: 'Tom',
    tier: SubscriptionTier.pro,
    memberSince: 'June 2026',
    preferredLanguages: ['en', 'hi'],
    themeMode: ThemeMode.dark,
  );

  AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // User profile card
            Card(
              color: const Color(0xFF221C40),
              margin: const EdgeInsets.only(bottom: 24),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xFFA898FF),
                          child: Icon(Icons.person, color: Color(0xFF0B0914), size: 30),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Tom',
                              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Premium Member',
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Subscription tier
                    _SubscriptionTierRow(
                      tier: _userProfile.tier,
                      onToggle: () {},
                    ),
                    const SizedBox(height: 24),
                    // Theme setting
                    _SettingTile(
                      title: 'Theme',
                      subtitle: _userProfile.themeMode == ThemeMode.dark ? 'Dark' : 'Light',
                      onTap: () {},
                    ),
                    _SettingTile(
                      title: 'Language',
                      subtitle: _userProfile.preferredLanguages.join(', '),
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            // PRO upgrade CTA
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF3A346B),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Go PRO₹499/₹4999',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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

class _SubscriptionTierRow extends StatefulWidget {
  final SubscriptionTier tier;
  final VoidCallback onToggle;
  const _SubscriptionTierRow({required this.tier, required this.onToggle});

  @override
  State<_SubscriptionTierRow> createState() => _SubscriptionTierRowState();
}

class _SubscriptionTierRowState extends State<_SubscriptionTierRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          widget.tier == SubscriptionTier.pro ? 'PRO' : 'Free',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: widget.onToggle,
          child: Text(widget.tier == SubscriptionTier.pro ? 'Switch to Free' : 'Go PRO ₹499'),
        ),
      ],
    );
  }
}

class _SettingTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _SettingTile({required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
      onTap: onTap,
    );
  }
}