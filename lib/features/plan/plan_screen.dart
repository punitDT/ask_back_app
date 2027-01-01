import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ask_back_app/domain/models/plan_item.dart';

class PlanScreen extends ConsumerStatefulWidget {
  const PlanScreen({super.key});

  @override
  ConsumerState<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends ConsumerState<PlanScreen> {
  late final List<PlanItem> _weekPlan;

  @override
  void initState() {
    super.initState();
    _weekPlan = [
      PlanItem(day: 'Monday', focus: '15-Minute Weeknight Dinner', bestTime: '6:00 PM', isPosted: false),
      PlanItem(day: 'Tuesday', focus: 'Goa 3-Day Itinerary', bestTime: '7:00 PM', isPosted: false),
      PlanItem(day: 'Wednesday', focus: 'Beginner Home Workout', bestTime: '7:00 AM', isPosted: false),
      PlanItem(day: 'Thursday', focus: '15-Minute Weeknight Dinner', bestTime: '6:30 PM', isPosted: false),
      PlanItem(day: 'Friday', focus: 'Goa 3-Day Itinerary', bestTime: '8:00 PM', isPosted: false),
      PlanItem(day: 'Saturday', focus: 'Beginner Home Workout', bestTime: '9:00 AM', isPosted: false),
      PlanItem(day: 'Sunday', focus: '15-Minute Weeknight Dinner', bestTime: '5:00 PM', isPosted: false),
    ];
  }

  void _togglePosted(int index) {
    setState(() {
      final item = _weekPlan[index];
      _weekPlan[index] = item.copyWith(isPosted: !item.isPosted);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Plan')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Your week at a glance. Post when the timing is right.', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 16.h),
            for (int i = 0; i < _weekPlan.length; i++) ...[
              _PlanCard(item: _weekPlan[i], onToggle: () => _togglePosted(i)),
              SizedBox(height: 12.h),
            ],
            SizedBox(height: 8.h),
            Text('Tip: evenings work well for food, mornings for fitness (demo heuristic).', style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final PlanItem item;
  final VoidCallback onToggle;
  const _PlanCard({required this.item, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Row(
          children: [
            Container(
              width: 44.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: item.isPosted ? const Color(0xFF7EE081).withValues(alpha: 0.18) : const Color(0xFFA898FF).withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(item.day.substring(0, 2).toUpperCase(), style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: item.isPosted ? const Color(0xFF7EE081) : const Color(0xFFA898FF))),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.focus, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
                  SizedBox(height: 4.h),
                  Row(children: [
                    Icon(Icons.schedule, size: 14.sp, color: const Color(0xFFB3ACD6)),
                    SizedBox(width: 4.w),
                    Flexible(child: Text('Best time: ${item.bestTime}', style: theme.textTheme.bodySmall, overflow: TextOverflow.ellipsis)),
                  ]),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            TextButton(
              onPressed: onToggle,
              child: Text(item.isPosted ? 'Posted' : 'Mark'),
            ),
          ],
        ),
      ),
    );
  }
}
