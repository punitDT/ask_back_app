import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});
  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ideas = [...sampleIdeas]..sort((a,b)=>b.askCount.compareTo(a.askCount));
    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('What your audience is asking', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 12.h),
            Wrap(spacing: 8.w, children: [
              ChoiceChip(label: const Text('7 days'), selected: _days == 7, onSelected: (_) => setState(() => _days = 7)),
              ChoiceChip(label: const Text('30 days'), selected: _days == 30, onSelected: (_) => setState(() => _days = 30)),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(child: _stat(context, '196', 'Comments read')),
              SizedBox(width: 12.w),
              Expanded(child: _stat(context, '26', 'Unique asks')),
            ]),
            SizedBox(height: 16.h),
            for (final idea in ideas) ...[
              Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${idea.askCount} asks · ${idea.category}', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                SizedBox(height: 6.h),
                Text(idea.name, style: theme.textTheme.titleMedium),
              ]))),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 8.h),
            OutlinedButton(onPressed: () => context.push('/language-mix'), child: const Text('Language mix')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/history'), child: const Text('Past analyses')),
          ],
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, String n, String l) {
    final theme = Theme.of(context);
    return Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(n, style: theme.textTheme.displayLarge?.copyWith(fontSize: 28.sp)),
      SizedBox(height: 4.h),
      Text(l, style: theme.textTheme.bodySmall),
    ])));
  }
}
