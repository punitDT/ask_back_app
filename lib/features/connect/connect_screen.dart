import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});
  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  final Map<String, bool> _connected = {'Instagram': true, 'YouTube': false, 'TikTok': false};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Connect accounts')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('You sign in on each platform’s own page. We never see your password.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final name in _connected.keys) ...[
              _AccountCard(
                name: name,
                subtitle: name == 'Instagram'
                    ? 'Reels & post comments'
                    : name == 'YouTube'
                        ? 'Shorts & video comments'
                        : 'Video comments',
                connected: _connected[name]!,
                onTap: () => setState(() => _connected[name] = !_connected[name]!),
              ),
              SizedBox(height: 12.h),
            ],
            SizedBox(height: 8.h),
            ElevatedButton(onPressed: () => context.pop(), child: const Text('Done')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/add-comments'), child: const Text('Paste comments instead')),
          ],
        ),
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final bool connected;
  final VoidCallback onTap;
  const _AccountCard({required this.name, required this.subtitle, required this.connected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(connected ? 'Connected' : 'Not connected', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700, letterSpacing: 0.4)),
                  SizedBox(height: 4.h),
                  Text(name, style: theme.textTheme.titleMedium),
                  SizedBox(height: 2.h),
                  Text(connected ? '@tom.creates · Tap to disconnect' : subtitle, style: theme.textTheme.bodySmall),
                ]),
              ),
              SizedBox(width: 12.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: connected ? theme.colorScheme.primary.withValues(alpha: 0.15) : theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(999.r),
                ),
                child: Text(connected ? 'Connected' : 'Connect', style: theme.textTheme.bodySmall?.copyWith(color: connected ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
