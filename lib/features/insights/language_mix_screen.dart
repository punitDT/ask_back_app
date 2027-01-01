import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LanguageMixScreen extends StatelessWidget {
  const LanguageMixScreen({super.key});

  static const _langs = [
    ('English', 42),
    ('Hindi', 31),
    ('Hinglish', 22),
    ('Other', 5),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Languages')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Last 30 days · comments by language', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final l in _langs) ...[
              Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [Expanded(child: Text(l.$1, style: theme.textTheme.titleMedium)), Text('${l.$2}%', style: theme.textTheme.bodySmall)]),
                SizedBox(height: 10.h),
                ClipRRect(borderRadius: BorderRadius.circular(999.r), child: LinearProgressIndicator(value: l.$2 / 100, minHeight: 8.h, backgroundColor: theme.colorScheme.surfaceContainerHighest)),
              ]))),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 8.h),
            Text('Tip: generate captions in the top 2 languages for wider reach.', style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
