import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class IdeasScreen extends StatefulWidget {
  const IdeasScreen({super.key});
  @override
  State<IdeasScreen> createState() => _IdeasScreenState();
}

class _IdeasScreenState extends State<IdeasScreen> {
  String _filter = 'All';
  static const _filters = ['All', 'Food', 'Travel', 'Fitness'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ideas = [...sampleIdeas]..sort((a, b) => b.askCount.compareTo(a.askCount));
    final filtered = _filter == 'All' ? ideas : ideas.where((i) => i.category == _filter).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Ideas')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Ranked by how many people asked', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 8.w, runSpacing: 8.h,
              children: _filters.map((f) {
                final selected = f == _filter;
                return ChoiceChip(label: Text(f), selected: selected, onSelected: (_) => setState(() => _filter = f));
              }).toList(),
            ),
            SizedBox(height: 16.h),
            for (int i = 0; i < filtered.length; i++) ...[
              _IdeaTile(idea: filtered[i], highlight: i == 0 && _filter == 'All'),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _IdeaTile extends StatelessWidget {
  final SampleIdea idea;
  final bool highlight;
  const _IdeaTile({required this.idea, required this.highlight});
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
            Text('${idea.askCount} people asked', style: theme.textTheme.bodySmall?.copyWith(color: sub, fontWeight: FontWeight.w700)),
            SizedBox(height: 6.h),
            Text(idea.name, style: theme.textTheme.titleMedium?.copyWith(fontSize: 17.sp, color: fg)),
            SizedBox(height: 4.h),
            Text('"${idea.sampleComments.first}" · ${idea.sourcePost}', style: theme.textTheme.bodySmall?.copyWith(color: sub)),
          ]),
        ),
      ),
    );
  }
}
