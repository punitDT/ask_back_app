import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  static const List<Map<String, String>> _slides = [
    {
      'title': 'Real comments',
      'body': '"recipe please 🙏", "which city is this?", "gym routine share karo"'
    },
    {
      'title': 'Clustered topics',
      'body': 'weeknight dinner / Goa itinerary / beginner workout'
    },
    {
      'title': 'Outputs',
      'body': 'Hook · Script · Caption · Plan'
    },
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 12.h),
              Text(
                'AskBack',
                style: theme.textTheme.displayLarge?.copyWith(fontSize: 36.sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),
              Text(
                'Turn repeat questions into content ideas.',
                style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6)),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Expanded(
                child: ListView.separated(
                  itemCount: _slides.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12.h),
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Card(
                      child: Padding(
                        padding: EdgeInsets.all(16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(slide['title']!, style: theme.textTheme.titleLarge?.copyWith(fontSize: 20.sp)),
                            SizedBox(height: 8.h),
                            Text(
                              slide['body']!,
                              style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),
              ElevatedButton(
                onPressed: () => context.go('/connect'),
                child: const Text('Get started'),
              ),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: () => context.go('/today'),
                child: Text('Continue as guest', style: TextStyle(fontSize: 14.sp)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
