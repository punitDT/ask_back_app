import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/plan_item.dart';

class PlanScreen extends ConsumerWidget {
  PlanScreen({super.key});

  // Sample week plan Mon-Sun per spec
  final List<PlanItem> _weekPlan = [
    PlanItem(
      day: 'Monday',
      focus: 'Weeknight Dinner',
      bestTime: '6:00 PM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Tuesday',
      focus: 'Goa Itinerary',
      bestTime: '7:00 PM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Wednesday',
      focus: 'Beginner Workout',
      bestTime: '7:00 AM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Thursday',
      focus: 'Weeknight Dinner',
      bestTime: '6:30 PM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Friday',
      focus: 'Goa Itinerary',
      bestTime: '8:00 PM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Saturday',
      focus: 'Beginner Workout',
      bestTime: '9:00 AM',
      isPosted: false,
    ),
    PlanItem(
      day: 'Sunday',
      focus: 'Weeknight Dinner',
      bestTime: '5:00 PM',
      isPosted: false,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Weekly content plan (Mon-Sun):',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _weekPlan.length,
                itemBuilder: (context, index) {
                  final item = _weekPlan[index];
                  return Card(
                    color: const Color(0xFF221C40),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Text(
                        item.day[0],
                        style: const TextStyle(color: Colors.white, fontSize: 24),
                      ),
                      title: Text(
                        item.focus,
                        style: const TextStyle(color: Colors.white),
                      ),
                      trailing: const Icon(Icons.calendar_today, color: Colors.grey),
                      subtitle: Text(
                        'Best time: ${item.bestTime}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Toggle post status
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Plan updated')),
                );
              },
              child: const Text('Mark Posted'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.darkTheme.colorScheme.primary,
                foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}