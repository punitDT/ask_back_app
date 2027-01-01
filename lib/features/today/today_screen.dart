import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';

class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ideas = [...sampleIdeas]..sort((a, b) => b.askCount.compareTo(a.askCount));
    return Scaffold(
      appBar: AppBar(
        title: const Text('AskBack'),
        actions: [
          IconButton(onPressed: () => context.push('/notifications'), icon: const Icon(Icons.notifications_none), tooltip: 'Notifications'),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Hi, Tom', style: theme.textTheme.displayLarge),
            SizedBox(height: 6.h),
            Text('Make this next', style: theme.textTheme.titleLarge?.copyWith(fontSize: 20.sp)),
            SizedBox(height: 4.h),
            Text('Top requests from your last 3 posts', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 18.h),
            for (int i = 0; i < ideas.length; i++) ...[
              _IdeaCard(idea: ideas[i], highlight: i == 0),
              SizedBox(height: 12.h),
            ],
            SizedBox(height: 8.h),
            ElevatedButton.icon(onPressed: () => context.push('/add-comments'), icon: const Icon(Icons.refresh), label: const Text('Fetch new comments')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/connect'), child: const Text('Manage accounts')),
          ],
        ),
      ),
    );
  }
}

class _IdeaCard extends StatelessWidget {
  final SampleIdea idea;
  final bool highlight;
  const _IdeaCard({required this.idea, required this.highlight});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = highlight ? theme.colorScheme.primary : null;
    final fg = highlight ? (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white) : theme.colorScheme.onSurface;
    final sub = highlight ? fg.withValues(alpha: 0.75) : theme.colorScheme.onSurfaceVariant;
    return Card(
      color: bg,
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: () => context.push('/idea/${idea.id}'),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${idea.askCount} people asked', style: theme.textTheme.bodySmall?.copyWith(color: sub, fontWeight: FontWeight.w700, letterSpacing: 0.4)),
            SizedBox(height: 6.h),
            Text(idea.name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 20.sp, color: fg)),
            SizedBox(height: 4.h),
            Text('"${idea.sampleComments.first}" · ${idea.sourcePost}', style: theme.textTheme.bodySmall?.copyWith(color: sub)),
            SizedBox(height: 10.h),
            Wrap(spacing: 8.w, runSpacing: 8.h, children: [
              _pill(context, idea.category, highlight),
              _pill(context, idea.language == Language.hinglish ? 'HI + EN' : 'EN', highlight),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget _pill(BuildContext context, String label, bool highlight) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: highlight ? Colors.black.withValues(alpha: 0.12) : theme.colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(label, style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: highlight ? (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white) : theme.colorScheme.primary)),
    );
  }
}
