import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/core/providers/theme_provider.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final mode = ref.watch(themeModeProvider);
    final controller = ref.read(themeModeProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Me')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Row(
              children: [
                CircleAvatar(radius: 30.r, backgroundColor: theme.colorScheme.primary, child: Icon(Icons.person, color: theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white, size: 30.sp)),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Tom', style: theme.textTheme.displayLarge?.copyWith(fontSize: 26.sp)),
                    SizedBox(height: 2.h),
                    Text('@tom.creates · Free plan · Food & travel', style: theme.textTheme.bodySmall),
                  ]),
                ),
              ],
            ),
            SizedBox(height: 18.h),
            _ProCard(onTap: () => context.push('/go-pro')),
            SizedBox(height: 14.h),
            _MenuCard(children: [
              _MenuItem(icon: Icons.badge_outlined, title: 'Edit profile', subtitle: 'Name, handle and creator focus', onTap: () => context.push('/edit-profile')),
              _divider(),
              _MenuItem(icon: Icons.link, title: 'Connected accounts', subtitle: 'Instagram connected · YouTube, TikTok off', onTap: () => context.push('/connected-accounts')),
              _divider(),
              _ThemeMenuItem(mode: mode, onChanged: controller.setMode),
              _divider(),
              _MenuItem(icon: Icons.groups_outlined, title: 'Collab brief', subtitle: 'Editor brief, share link and replies', onTap: () => context.push('/collab')),
              _divider(),
              _MenuItem(icon: Icons.help_outline, title: 'Help and privacy', subtitle: 'Comments source, password and data', onTap: () => context.push('/help-privacy')),
            ]),
            SizedBox(height: 14.h),
            _MenuCard(children: [
              _MenuItem(
                icon: Icons.logout,
                title: 'Sign out',
                subtitle: 'Keep local data and return to sign in',
                onTap: () => context.go('/sign-in'),
              ),
              _divider(),
              _MenuItem(
                icon: Icons.delete_outline,
                title: 'Erase my data',
                subtitle: 'Remove local comments, plans and history',
                danger: true,
                onTap: () => _confirmErase(context),
              ),
            ]),
            SizedBox(height: 18.h),
            Text('AskBack v1.0.0 · local-first', style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1);

  Future<void> _confirmErase(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Erase my data?'),
        content: const Text('This clears local comments, plans, history and preferences. The demo can be restarted from onboarding.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Erase')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Local data erased (demo).')));
      context.go('/onboarding');
    }
  }
}

class _ProCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ProCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.secondary,
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('PLAN', style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.85), fontWeight: FontWeight.w800, letterSpacing: 0.8)),
            SizedBox(height: 6.h),
            Text('Upgrade to Pro', style: theme.textTheme.titleLarge?.copyWith(color: Colors.white)),
            SizedBox(height: 4.h),
            Text('More analyses, history, languages, collab links', style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.9))),
          ]),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final List<Widget> children;
  const _MenuCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(child: Column(children: children));
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool danger;
  const _MenuItem({required this.icon, required this.title, required this.subtitle, required this.onTap, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = danger ? const Color(0xFFFF8A8A) : theme.colorScheme.onSurface;
    return ListTile(
      leading: Icon(icon, color: danger ? color : theme.colorScheme.primary),
      title: Text(title, style: theme.textTheme.bodyLarge?.copyWith(color: color, fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _ThemeMenuItem extends StatelessWidget {
  final ThemeMode mode;
  final ValueChanged<ThemeMode> onChanged;
  const _ThemeMenuItem({required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.palette_outlined, color: theme.colorScheme.primary),
          SizedBox(width: 16.w),
          Expanded(child: Text('Appearance', style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700))),
        ]),
        SizedBox(height: 10.h),
        Wrap(spacing: 8.w, children: [
          for (final m in ThemeMode.values)
            ChoiceChip(
              label: Text(switch (m) { ThemeMode.dark => 'Dark', ThemeMode.light => 'Light', ThemeMode.system => 'System' }),
              selected: mode == m,
              onSelected: (_) => onChanged(m),
            ),
        ]),
      ]),
    );
  }
}
