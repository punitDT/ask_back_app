import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CollabScreen extends StatelessWidget {
  const CollabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Collab brief')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Share a clear brief with your editor or collaborator.', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 16.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('This week’s focus', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp)),
                  SizedBox(height: 10.h),
                  _bullet(context, '15-min weeknight dinner (top ask)'),
                  _bullet(context, 'Goa 3-day itinerary'),
                  _bullet(context, 'Beginner home workout (Hinglish)'),
                ]),
              ),
            ),
            SizedBox(height: 12.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Output languages', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp)),
                  SizedBox(height: 10.h),
                  Wrap(spacing: 8.w, runSpacing: 8.h, children: [
                    for (final l in const ['English', 'Hindi', 'Hinglish'])
                      Chip(label: Text(l), backgroundColor: const Color(0xFF3A346B), side: BorderSide.none),
                  ]),
                ]),
              ),
            ),
            SizedBox(height: 12.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Reply templates', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp)),
                  SizedBox(height: 10.h),
                  _template(context, '“Made this! Full recipe dropping tomorrow 🙌”'),
                  SizedBox(height: 8.h),
                  _template(context, '“Goa plan aa raha hai — 3-day itinerary, save kar lo!”'),
                ]),
              ),
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share link copied (demo).')));
              },
              icon: const Icon(Icons.link),
              label: const Text('Copy share link'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bullet(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('• ', style: Theme.of(context).textTheme.bodyMedium),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
      ]),
    );
  }

  Widget _template(BuildContext context, String text) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(color: const Color(0xFF130F26), borderRadius: BorderRadius.circular(10.r), border: Border.all(color: const Color(0xFF333047))),
      child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}
