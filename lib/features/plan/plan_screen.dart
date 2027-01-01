import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  static const _items = [
    (day: 'Mon', name: '15-min weeknight dinner', time: '7:30 pm', note: 'Best time based on last 4 food reels', status: 'Due today', color: true),
    (day: 'Wed', name: 'Goa 3-day itinerary', time: '6:00 pm', note: 'Travel series', status: 'Scheduled', color: false),
    (day: 'Fri', name: 'Beginner home workout', time: '8:00 am', note: 'Fitness series', status: 'Scheduled', color: false),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Plan')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('This week · 3 ideas scheduled', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final item in _items) ...[
              _PlanCard(day: item.day, name: item.name, time: item.time, note: item.note, status: item.status, highlight: item.color),
              SizedBox(height: 12.h),
            ],
            SizedBox(height: 8.h),
            ElevatedButton(onPressed: () => context.push('/batch-checklist'), child: const Text('Shoot-day checklist')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/notifications'), child: const Text('Notification settings')),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String day; final String name; final String time; final String note; final String status; final bool highlight;
  const _PlanCard({required this.day, required this.name, required this.time, required this.note, required this.status, required this.highlight});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = highlight ? theme.colorScheme.primary : null;
    final fg = highlight ? (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white) : theme.colorScheme.onSurface;
    final sub = highlight ? fg.withValues(alpha: 0.75) : theme.colorScheme.onSurfaceVariant;
    return Card(
      color: bg,
      child: InkWell(borderRadius: BorderRadius.circular(22.r), onTap: () => context.push('/planned/${day.toLowerCase()}'), child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('$day · $time · ${status == 'Due today' ? 'Not posted' : status}', style: theme.textTheme.bodySmall?.copyWith(color: sub, fontWeight: FontWeight.w700)),
        SizedBox(height: 6.h),
        Text(name, style: theme.textTheme.titleMedium?.copyWith(color: fg, fontSize: 17.sp)),
        SizedBox(height: 4.h),
        Text(note, style: theme.textTheme.bodySmall?.copyWith(color: sub)),
        if (status == 'Due today') ...[SizedBox(height: 10.h), Container(padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h), decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(999.r)), child: Text('Due today', style: theme.textTheme.bodySmall?.copyWith(color: fg, fontWeight: FontWeight.w700)))],
      ]))),
    );
  }
}
