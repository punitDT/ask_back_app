import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _reminders = true;
  bool _digest = true;
  bool _spike = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Reminders and digests.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            Card(child: Column(children: [
              SwitchListTile.adaptive(value: _reminders, onChanged: (v) => setState(() => _reminders = v), title: const Text('Post reminders'), subtitle: const Text('Day-of nudge 1 hour before planned time')),
              Divider(height: 1.h),
              SwitchListTile.adaptive(value: _digest, onChanged: (v) => setState(() => _digest = v), title: const Text('Weekly digest'), subtitle: const Text('Top asks every Monday 9 am')),
              Divider(height: 1.h),
              SwitchListTile.adaptive(value: _spike, onChanged: (v) => setState(() => _spike = v), title: const Text('New comment spike'), subtitle: const Text('When one post gets 10+ similar asks in 24h')),
            ])),
            SizedBox(height: 20.h),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Notification settings saved.'))); Navigator.pop(context); }, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
