import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelpPrivacyScreen extends StatelessWidget {
  const HelpPrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Help and privacy')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            _Faq(
              title: 'Where do comments come from?',
              body: 'Connected accounts or text you paste. AskBack does not scrape private accounts.',
            ),
            _Faq(
              title: 'Do you see my password?',
              body: 'No. In the production flow you sign in on Instagram, YouTube, or TikTok themselves. This build uses local demo toggles only.',
            ),
            _Faq(
              title: 'How is my data stored?',
              body: 'Phase 1 is local-first. Ideas, plans, history and preferences stay on this device. Firebase is not called.',
            ),
            _Faq(
              title: 'Can I export or erase data?',
              body: 'You can copy briefs, captions and scripts. Use Me → Erase my data to clear local demo data.',
            ),
            SizedBox(height: 12.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Text(
                  'AskBack only uses food, travel and fitness sample content. It does not use mic, camera, lighting or gear examples.',
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Faq extends StatelessWidget {
  final String title;
  final String body;
  const _Faq({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: theme.textTheme.titleMedium),
            SizedBox(height: 6.h),
            Text(body, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant, height: 1.45)),
          ]),
        ),
      ),
    );
  }
}
