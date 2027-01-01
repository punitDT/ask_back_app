import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class ScheduleScreen extends StatefulWidget {
  final String ideaId;
  const ScheduleScreen({super.key, required this.ideaId});
  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  String _day = 'Mon';
  final _note = TextEditingController(text: 'Shoot in kitchen before dinner rush');
  static const _days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];

  @override
  void dispose() { _note.dispose(); super.dispose(); }

  String _suggestedFor(SampleIdea idea) {
    switch (idea.category) {
      case 'Food': return '7:30 – 8:30 pm IST';
      case 'Travel': return '6:00 – 7:00 pm IST';
      case 'Fitness': return '7:00 – 8:00 am IST';
      default: return '7:00 pm IST';
    }
  }

  String _reasonFor(SampleIdea idea) {
    switch (idea.category) {
      case 'Food': return 'Your food reels averaged +34% watch time in this window last month.';
      case 'Travel': return 'Travel posts got more saves in the early evening window.';
      case 'Fitness': return 'Morning slots performed best for fitness routines.';
      default: return 'Based on your recent posting pattern.';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = ideaById(widget.ideaId);
    return Scaffold(
      appBar: AppBar(title: const Text('Add to plan')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text(idea.name, style: theme.textTheme.titleLarge),
            SizedBox(height: 14.h),
            Wrap(spacing: 8.w, runSpacing: 8.h, children: _days.map((d) => ChoiceChip(label: Text(d), selected: _day == d, onSelected: (_) => setState(() => _day = d))).toList()),
            SizedBox(height: 16.h),
            Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Suggested time', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
              SizedBox(height: 6.h),
              Text(_suggestedFor(idea), style: theme.textTheme.titleMedium),
              SizedBox(height: 4.h),
              Text(_reasonFor(idea), style: theme.textTheme.bodySmall),
            ]))),
            SizedBox(height: 16.h),
            Text('Note (optional)', style: theme.textTheme.bodySmall),
            SizedBox(height: 6.h),
            TextField(controller: _note),
            SizedBox(height: 24.h),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved to plan (demo).'))); Navigator.pop(context); }, child: const Text('Save to plan')),
          ],
        ),
      ),
    );
  }
}
