import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  // Per spec: Me screen content
  static const UserProfile _sampleProfile = UserProfile(
    id: 'profile_1',
    name: 'Tom',
    handle: 'tom.creates',
    isPro: false,
    tier: SubscriptionTier.free,
    themeMode: ThemeMode.dark,
    outputLanguages: [Language.en, Language.hi],
  );

  // Go Pro pricing per spec
  static const List<Map<String, String>> _proTiers = const [
    {'tier': 'Monthly', 'price': '₹499 / mo'},
    {'tier': 'Yearly', 'price': '₹4999 / yr'},
  ];

  // Help cards per spec
  static const List<Map<String, String>> _helpCards = const [
    {'title': 'Comments source', 'detail': 'All comments are sourced from posted reels/videos. No mic/camera/gear content.'},
    {'title': 'No password', 'detail': 'We never ask for your password. Ever.'},
    {'title': 'Export/erase', 'detail': 'You can export your data or erase everything locally.'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Profile header
          SliverToBoxAdapter(
            child: _ProfileHeader(profile: _sampleProfile),
          ),
          // Section: Pro
          SliverToBoxAdapter(
            child: _ProSection(proTiers: _proTiers),
          ),
          // Section: Edit profile
          SliverToBoxAdapter(
            child: _EditProfileSection(),
          ),
          // Section: Appearance (theme toggle)
          SliverToBoxAdapter(
            child: _AppearanceSection(),
          ),
          // Section: Help
          SliverToBoxAdapter(
            child: _HelpSection(helpCards: _helpCards),
          ),
          // Section: Erase/Sign out
          SliverToBoxAdapter(
            child: _EraseSignoutSection(),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserProfile profile;
  const _ProfileHeader({required this.profile, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFA898FF),
              child: Text(
                profile.handle.substring(0, 2).toUpperCase(),
                style: const TextStyle(color: Color(0xFF1A0F26), fontSize: 24),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              profile.name,
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700),
            ),
            Text(
              '@${profile.handle}',
              style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 14),
            ),
            if (profile.isPro) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF07C988),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'PRO',
                  style: TextStyle(color: Color(0xFF05110F), fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              const Text(
                'Go PRO',
                style: TextStyle(color: Color(0xFFFFB38A), fontSize: 12),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProSection extends StatelessWidget {
  final List<Map<String, String>> proTiers;
  const _ProSection({required this.proTiers, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Go PRO',
              style: TextStyle(color: Color(0xFFFFB38A), fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            ..._proTiers.map((tier) => _ProTierTile(tier: tier)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Upgrade'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProTierTile extends StatelessWidget {
  final Map<String, String> tier;
  const _ProTierTile({required this.tier, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(tier['tier']!),
      subtitle: Text(tier['price']!),
      trailing: ElevatedButton(
        onPressed: () {},
        child: const Text('Select'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFA898FF),
          foregroundColor: Color(0xFF1A0F26),
        ),
      ),
    );
  }
}

class _EditProfileSection extends StatelessWidget {
  const _EditProfileSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Edit profile',
              style: TextStyle(color: Color(0xFFFFB38A), fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            _EditableField(label: 'Name', initialValue: 'Tom'),
            const SizedBox(height: 8),
            _EditableField(label: 'Handle', initialValue: 'tom.creates'),
            const SizedBox(height: 8),
            _EditableField(label: 'Focus tags', initialValue: 'Food, travel, fitness'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Save changes'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditableField extends StatelessWidget {
  final String label;
  final String initialValue;
  const _EditableField({required this.label, required this.initialValue, super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        hintText: initialValue,
      ),
    );
  }
}

class _AppearanceSection extends StatelessWidget {
  const _AppearanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Appearance',
              style: TextStyle(color: Color(0xFFFFB38A), fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            ListTile(
              title: const Text('Dark mode (default)'),
              trailing: const Switch(value: true, onChanged: (_) {}),
              onChanged: (_) {},
            ),
            ListTile(
              title: const Text('Light mode'),
              trailing: const Switch(value: false, onChanged: (_) {}),
              onChanged: (_) {},
            ),
          ],
        ),
      ),
    );
  }
}

class _HelpSection extends StatelessWidget {
  final List<Map<String, String>> helpCards;
  const _HelpSection({required this.helpCards, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Help',
              style: TextStyle(color: Color(0xFFFFB38A), fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            ..._helpCards.map((card) => _HelpCardTile(title: card['title']!, detail: card['detail']!)),
          ],
        ),
      ),
    );
  }
}

class _HelpCardTile extends StatelessWidget {
  final String title;
  final String detail;
  const _HelpCardTile({required this.title, required this.detail, super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      subtitle: Text(detail, style: TextStyle(color: Color(0xFF6B6490), fontSize: 12)),
    );
  }
}

class _EraseSignoutSection extends StatelessWidget {
  const _EraseSignoutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Account actions',
              style: TextStyle(color: Color(0xFFFFB38A), fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // TODO: Erase all local data + return to onboarding
              },
              child: const Text('Erase all data'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(12),
                backgroundColor: Colors.red,
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                // TODO: Sign out (keep data by default)
              },
              child: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
