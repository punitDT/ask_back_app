import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  static final List<TopicIdea> _sampleIdeas = [
    TopicIdea(
      name: '15-Minute Weeknight Dinner',
      hooks: const ['Recipe please 🙏', 'Quick and delicious', 'Family favorite'],
      scripts: const ['Heat oil in a pan...', 'Add vegetables...', 'Serve hot with rice.'],
      captions: const ['Dinner in 15 minutes! 🍽️', 'Quick and tasty weeknight meal.'],
      askCount: 12,
      category: 'Dinner',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Goa 3-Day Itinerary',
      hooks: const ['Dreaming of Goa?', 'Sun, sand, and...', "Don't miss this!"],
      scripts: const ['Day 1: Beach time...', 'Day 2: Old Goa exploration...', 'Day 3: Night market fun...'],
      captions: const ['Your ultimate Goa guide! 🌴', '3 days of paradise.'],
      askCount: 8,
      category: 'Travel',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Beginner Home Workout',
      hooks: const ['Gym routine share karo', 'No equipment needed', 'Feel the burn'],
      scripts: const ['Warm up for 5 minutes...', 'Squats: 3 sets of 12...', 'Cool down and stretch.'],
      captions: const ['Get fit at home! 💪', 'Beginner-friendly workout.'],
      askCount: 15,
      category: 'Fitness',
      language: Language.hinglish,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final ideas = [..._sampleIdeas]..sort((a, b) => b.askCount.compareTo(a.askCount));
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's ideas"),
        actions: [
          IconButton(
            tooltip: 'Add comments',
            onPressed: () => context.push('/connect'),
            icon: const Icon(Icons.add_comment_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text(
              'Ranked by what your audience keeps asking for.',
              style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6)),
            ),
            SizedBox(height: 16.h),
            for (int i = 0; i < ideas.length; i++) ...[
              _IdeaCard(rank: i + 1, idea: ideas[i]),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _IdeaCard extends StatelessWidget {
  final int rank;
  final TopicIdea idea;
  const _IdeaCard({required this.rank, required this.idea});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28.w,
                  height: 28.w,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFA898FF).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text('$rank', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFA898FF))),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    idea.name,
                    style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp),
                  ),
                ),
                SizedBox(width: 8.w),
                _LangChip(label: idea.language.displayName),
              ],
            ),
            SizedBox(height: 10.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _MetaPill(icon: Icons.category_outlined, label: idea.category),
                _MetaPill(icon: Icons.question_answer_outlined, label: '${idea.askCount} asks'),
              ],
            ),
            SizedBox(height: 12.h),
            Text('Hooks', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: idea.hooks
                  .map((h) => Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3A346B),
                          borderRadius: BorderRadius.circular(999.r),
                        ),
                        child: Text(h, style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFE4E2FF))),
                      ))
                  .toList(),
            ),
            SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.go('/ideas'),
                    icon: const Icon(Icons.lightbulb_outline, size: 18),
                    label: const Text('See idea'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size.fromHeight(44.h),
                      side: const BorderSide(color: Color(0xFFA898FF)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.go('/plan'),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Add to plan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaPill({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xFF130F26),
        borderRadius: BorderRadius.circular(999.r),
        border: Border.all(color: const Color(0xFF333047)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14.sp, color: const Color(0xFFB3ACD6)),
        SizedBox(width: 6.w),
        Text(label, style: theme.textTheme.bodySmall),
      ]),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  const _LangChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xFF7EE081).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: const Color(0xFF7EE081), fontWeight: FontWeight.w600)),
    );
  }
}
