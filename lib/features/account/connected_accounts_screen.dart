import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConnectedAccountsScreen extends StatefulWidget {
  const ConnectedAccountsScreen({super.key});
  @override
  State<ConnectedAccountsScreen> createState() => _ConnectedAccountsScreenState();
}

class _ConnectedAccountsScreenState extends State<ConnectedAccountsScreen> {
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
            Text('OAuth only. Disconnect anytime. This build stores demo toggles locally.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final entry in _connected.entries) ...[
              Card(
                color: entry.value ? theme.colorScheme.primary.withValues(alpha: 0.12) : null,
                child: SwitchListTile.adaptive(
                  value: entry.value,
                  onChanged: (v) => setState(() => _connected[entry.key] = v),
                  title: Text(entry.key, style: theme.textTheme.titleMedium),
                  subtitle: Text(entry.value ? '@tom.creates · Tap to disconnect' : 'Tap to connect'),
                  secondary: Icon(
                    entry.key == 'Instagram' ? Icons.camera_alt_outlined : entry.key == 'YouTube' ? Icons.play_arrow : Icons.music_note,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 12.h),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Done')),
          ],
        ),
      ),
    );
  }
}
