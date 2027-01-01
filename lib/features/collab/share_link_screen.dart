import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShareLinkScreen extends StatelessWidget {
  final String ideaId;
  const ShareLinkScreen({super.key, required this.ideaId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const link = 'askback.app/i/tom-goa-3day';
    return Scaffold(
      appBar: AppBar(title: const Text('Share with team')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Anyone with the link can view the script (no edit).', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            Card(
              color: theme.colorScheme.primary,
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('LINK', style: theme.textTheme.bodySmall?.copyWith(color: theme.brightness == Brightness.dark ? const Color(0xCC130F26) : Colors.white70, fontWeight: FontWeight.w800)),
                  SizedBox(height: 6.h),
                  SelectableText(link, style: theme.textTheme.titleMedium?.copyWith(color: theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white)),
                ]),
              ),
            ),
            SizedBox(height: 12.h),
            const Card(child: ListTile(leading: Icon(Icons.lock_outline), title: Text('View only'), subtitle: Text('Expires in 14 days'))),
            SizedBox(height: 12.h),
            const Card(child: ListTile(leading: CircleAvatar(child: Text('P')), title: Text('Shared with'), subtitle: Text('@priya.edits · Editor'))),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () async {
                await Clipboard.setData(const ClipboardData(text: 'https://$link'));
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Link copied.')));
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy link'),
            ),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Email invite is a demo in this build.'))), child: const Text('Invite by email')),
          ]),
        ),
      ),
    );
  }
}
