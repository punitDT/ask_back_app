import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static const _runs = [
    ('28 Dec 2026', '4 posts · 3 ideas', 'Food + travel · 196 comments'),
    ('21 Dec 2026', '2 posts · 2 ideas', 'Fitness series start'),
    ('14 Dec 2026', '3 posts · 4 ideas', 'Goa trip dump'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            for (final r in _runs) ...[
              Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.$1, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                SizedBox(height: 6.h),
                Text(r.$2, style: theme.textTheme.titleMedium),
                SizedBox(height: 4.h),
                Text(r.$3, style: theme.textTheme.bodySmall),
              ]))),
              SizedBox(height: 10.h),
            ],
          ],
        ),
      ),
    );
  }
}
