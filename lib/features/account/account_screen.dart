import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  bool _isPro = true;
  bool _darkMode = true;
  String _language = 'EN + Hindi';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Me')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28.r,
                      backgroundColor: const Color(0xFFA898FF),
                      child: Icon(Icons.person, color: const Color(0xFF130F26), size: 28.sp),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tom', style: theme.textTheme.titleLarge?.copyWith(fontSize: 20.sp)),
                          SizedBox(height: 2.h),
                          Text('@tom.creates • member since June 2026', style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: (_isPro ? const Color(0xFFFFB38A) : const Color(0xFFB3ACD6)).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                      child: Text(_isPro ? 'PRO' : 'FREE', style: theme.textTheme.bodySmall?.copyWith(color: _isPro ? const Color(0xFFFFB38A) : const Color(0xFFB3ACD6), fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Card(
              child: Column(
                children: [
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
                    title: const Text('Pro plan'),
                    subtitle: Text(_isPro ? '₹499/mo or ₹4999/yr (demo)' : 'Upgrade for unlimited ideas'),
                    value: _isPro,
                    onChanged: (v) => setState(() => _isPro = v),
                  ),
                  Divider(height: 1.h),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
                    title: const Text('Dark mode'),
                    subtitle: const Text('Tom Violet theme'),
                    value: _darkMode,
                    onChanged: (v) => setState(() => _darkMode = v),
                  ),
                  Divider(height: 1.h),
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                    title: const Text('Output language'),
                    subtitle: Text(_language),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final picked = await showModalBottomSheet<String>(
                        context: context,
                        backgroundColor: const Color(0xFF221C40),
                        builder: (ctx) => SafeArea(
                          child: Column(mainAxisSize: MainAxisSize.min, children: [
                            SizedBox(height: 8.h),
                            for (final opt in const ['English', 'Hindi', 'EN + Hindi', 'Hinglish'])
                              ListTile(
                                title: Text(opt),
                                onTap: () => Navigator.pop(ctx, opt),
                              ),
                            SizedBox(height: 8.h),
                          ]),
                        ),
                      );
                      if (picked != null) setState(() => _language = picked);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Card(
              child: Column(children: [
                ListTile(
                  leading: const Icon(Icons.groups_outlined),
                  title: const Text('Collab brief'),
                  subtitle: const Text('Share a creator/editor brief'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/collab'),
                ),
                Divider(height: 1.h),
                ListTile(
                  leading: const Icon(Icons.help_outline),
                  title: const Text('Help'),
                  subtitle: const Text('How AskBack works'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('How AskBack works'),
                      content: const Text('Paste comments, we cluster repeat questions into topics, then generate hooks, scripts, captions and a weekly plan. Everything stays on your device in this build.'),
                      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
                    ),
                  ),
                ),
                Divider(height: 1.h),
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: Color(0xFFFF8A8A)),
                  title: const Text('Erase local data', style: TextStyle(color: Color(0xFFFF8A8A))),
                  subtitle: const Text('Remove comments and history from this device'),
                  onTap: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Erase local data?'),
                        content: const Text('This clears local comments and analysis history. This demo keeps sample ideas.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Erase')),
                        ],
                      ),
                    );
                    if (ok == true && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Local data erased (demo).')));
                    }
                  },
                ),
              ]),
            ),
            SizedBox(height: 20.h),
            Text('AskBack v1.0.0 • local-first', style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
