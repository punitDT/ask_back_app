import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class ABTestScreen extends StatelessWidget {
  final String ideaId;
  const ABTestScreen({super.key, required this.ideaId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = ideaById(ideaId);
    return Scaffold(
      appBar: AppBar(title: const Text('Test hooks')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Post two versions as Stories. We’ll track which gets more replies.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            _hookCard(context, 'Hook A', idea.hooks[0]),
            SizedBox(height: 12.h),
            _hookCard(context, 'Hook B', idea.hooks.length > 1 ? idea.hooks[1] : idea.hooks[0]),
            const Spacer(),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('48h test started (demo).'))); Navigator.pop(context); }, child: const Text('Start 48h test')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Skip — use Hook A')),
          ]),
        ),
      ),
    );
  }

  Widget _hookCard(BuildContext context, String label, String text) {
    final theme = Theme.of(context);
    return Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
      SizedBox(height: 6.h),
      Text(text, style: theme.textTheme.bodyLarge),
      SizedBox(height: 10.h),
      Container(padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h), decoration: BoxDecoration(color: theme.colorScheme.primary.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999.r)), child: Text('Ready', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700))),
    ])));
  }
}
