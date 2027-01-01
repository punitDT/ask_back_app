import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  static const _slides = [
    (
      title: 'Your audience already told you what to post',
      body: 'Repeat questions in comments are content ideas waiting to be made.',
      block: '“recipe please 🙏”\n“which city is this?”\n“gym routine share karo”',
      accent: true,
    ),
    (
      title: 'We group the same ask',
      body: 'Spam is filtered. Similar questions become ranked topics.',
      block: '1. 15-min weeknight dinners\n2. Beginner programming tutorial\n3. Beginner home workout',
      accent: false,
    ),
    (
      title: 'Leave with a script',
      body: 'Every idea ships with a hook, timed script, caption, and language variants.',
      block: 'Hook\nScript\nCaption\nPlan',
      accent: null,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < _slides.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 260), curve: Curves.easeOut);
    } else {
      context.go('/sign-in');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = _index == _slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text('AskBack', style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.primary)),
                  const Spacer(),
                  TextButton(onPressed: () => context.go('/sign-in'), child: const Text('Skip')),
                ],
              ),
              SizedBox(height: 8.h),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemBuilder: (context, i) {
                    final s = _slides[i];
                    final bg = s.accent == true
                        ? theme.colorScheme.primary
                        : s.accent == false
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.surface;
                    final fg = s.accent == null
                        ? theme.colorScheme.onSurface
                        : (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16.h),
                        Text(s.title, style: theme.textTheme.displayLarge),
                        SizedBox(height: 10.h),
                        Text(s.body, style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                        SizedBox(height: 28.h),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(22.w),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(24.r),
                            border: s.accent == null ? Border.all(color: theme.colorScheme.outline) : null,
                          ),
                          child: Text(
                            s.block,
                            style: theme.textTheme.titleLarge?.copyWith(color: fg, fontSize: 20.sp, height: 1.45),
                          ),
                        ),
                        const Spacer(),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_slides.length, (i) {
                  final active = i == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 8.h,
                    width: active ? 22.w : 8.w,
                    decoration: BoxDecoration(
                      color: active ? theme.colorScheme.primary : theme.colorScheme.outline,
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                  );
                }),
              ),
              SizedBox(height: 20.h),
              ElevatedButton(onPressed: _next, child: Text(isLast ? 'Get started' : 'Next')),
              SizedBox(height: 10.h),
              OutlinedButton(onPressed: () => context.go('/sign-in'), child: Text(isLast ? 'I already have an account' : 'Skip')),
            ],
          ),
        ),
      ),
    );
  }
}
