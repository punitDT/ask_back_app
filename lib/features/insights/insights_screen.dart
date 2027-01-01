import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  static const List<Map<String, dynamic>> _analysisHistory = [
    {'date': 'Dec 30, 2026', 'commentsAnalyzed': 45, 'ideasGenerated': 12},
    {'date': 'Dec 23, 2026', 'commentsAnalyzed': 38, 'ideasGenerated': 9},
    {'date': 'Dec 16, 2026', 'commentsAnalyzed': 52, 'ideasGenerated': 15},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('What your audience is asking for.', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 16.h),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Language mix (last 30 days)', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp)),
                    SizedBox(height: 14.h),
                    const _LanguageBar(label: 'English', percentage: 55, color: Color(0xFFA898FF)),
                    SizedBox(height: 10.h),
                    const _LanguageBar(label: 'Hindi', percentage: 25, color: Color(0xFFFFB38A)),
                    SizedBox(height: 10.h),
                    const _LanguageBar(label: 'Hinglish', percentage: 20, color: Color(0xFF7EE081)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text('Analysis history', style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp)),
            SizedBox(height: 10.h),
            for (final run in _analysisHistory) ...[
              Card(
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                  leading: Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(color: const Color(0xFFA898FF).withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10.r)),
                    child: Icon(Icons.analytics_outlined, color: const Color(0xFFA898FF), size: 22.sp),
                  ),
                  title: Text(run['date'] as String, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                  subtitle: Text('${run['commentsAnalyzed']} comments • ${run['ideasGenerated']} ideas', style: theme.textTheme.bodySmall),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _LanguageBar extends StatelessWidget {
  final String label;
  final int percentage;
  final Color color;
  const _LanguageBar({required this.label, required this.percentage, required this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
            Text('$percentage%', style: theme.textTheme.bodySmall),
          ],
        ),
        SizedBox(height: 6.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(999.r),
          child: LinearProgressIndicator(
            value: percentage / 100,
            minHeight: 8.h,
            backgroundColor: const Color(0xFF130F26),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
