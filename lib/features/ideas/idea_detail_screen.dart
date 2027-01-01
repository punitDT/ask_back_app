import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class IdeaDetailScreen extends StatefulWidget {
  final String ideaId;
  const IdeaDetailScreen({super.key, required this.ideaId});
  @override
  State<IdeaDetailScreen> createState() => _IdeaDetailScreenState();
}

class _IdeaDetailScreenState extends State<IdeaDetailScreen> {
  int _hook = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = ideaById(widget.ideaId);
    return Scaffold(
      appBar: AppBar(leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()), title: const Text('Idea')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text(idea.name, style: theme.textTheme.displayLarge?.copyWith(fontSize: 28.sp)),
            SizedBox(height: 6.h),
            Text('${idea.askCount} people asked on "${idea.sourcePost}"', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            Row(children: [
              ChoiceChip(label: const Text('Hook A'), selected: _hook == 0, onSelected: (_) => setState(() => _hook = 0)),
              SizedBox(width: 8.w),
              ChoiceChip(label: const Text('Hook B'), selected: _hook == 1, onSelected: (_) => setState(() => _hook = 1)),
            ]),
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(22.r)),
              child: Text(idea.hooks[_hook], style: theme.textTheme.titleLarge?.copyWith(color: theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white, fontSize: 18.sp, height: 1.4)),
            ),
            SizedBox(height: 18.h),
            Text('Sample comments', style: theme.textTheme.titleMedium),
            SizedBox(height: 8.h),
            for (final c in idea.sampleComments) ...[
              Card(child: Padding(padding: EdgeInsets.all(12.w), child: Text(c, style: theme.textTheme.bodyMedium))),
              SizedBox(height: 8.h),
            ],
            SizedBox(height: 12.h),
            ElevatedButton(onPressed: () => context.push('/script/${idea.id}'), child: const Text('Open script')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/schedule/${idea.id}'), child: const Text('Add to plan')),
            SizedBox(height: 10.h),
            TextButton(onPressed: () => context.push('/ab-test/${idea.id}'), child: const Text('A/B test hooks')),
          ],
        ),
      ),
    );
  }
}
