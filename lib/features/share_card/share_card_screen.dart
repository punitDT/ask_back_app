import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ShareCardScreen extends StatelessWidget {
  const ShareCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Share card')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('A simple story card you can share.', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 16.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF3A346B), Color(0xFF221C40)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: const Color(0xFFA898FF).withValues(alpha: 0.4)),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('ASKING FOR...', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFFFB38A), fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                SizedBox(height: 10.h),
                Text('15-Minute\nWeeknight Dinner', style: theme.textTheme.displayLarge?.copyWith(fontSize: 30.sp, height: 1.1)),
                SizedBox(height: 14.h),
                Text('“Recipe please 🙏”', style: theme.textTheme.bodyLarge?.copyWith(color: const Color(0xFFE4E2FF))),
                SizedBox(height: 18.h),
                Row(children: [
                  Container(padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h), decoration: BoxDecoration(color: const Color(0xFF130F26).withValues(alpha: 0.5), borderRadius: BorderRadius.circular(999.r)), child: Text('12 asks', style: theme.textTheme.bodySmall)),
                  const Spacer(),
                  Text('@tom.creates', style: theme.textTheme.bodySmall),
                ]),
              ]),
            ),
            SizedBox(height: 20.h),
            ElevatedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Card saved/shared (demo).'))),
              icon: const Icon(Icons.ios_share),
              label: const Text('Share'),
            ),
            SizedBox(height: 10.h),
            OutlinedButton(
              onPressed: () => Navigator.of(context).maybePop(),
              style: OutlinedButton.styleFrom(minimumSize: Size.fromHeight(48.h), side: const BorderSide(color: Color(0xFFA898FF)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
