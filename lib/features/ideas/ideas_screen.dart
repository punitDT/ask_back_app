import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';

class IdeasScreen extends ConsumerWidget {
  const IdeasScreen({super.key});

  static final List<TopicIdea> _ideas = [
    TopicIdea(
      name: '15-Minute Weeknight Dinner',
      hooks: const ['Recipe please 🙏', 'Quick and delicious', 'Family favorite'],
      scripts: const ['Hook: "Dinner in 15? Here\'s how."','Step 1: Heat oil, toss garlic.', 'Step 2: Add veggies + protein.', 'CTA: "Want the full recipe?"'],
      captions: const ['15-min dinner that actually slaps. 🍽️ #weeknightdinner', 'Busy day? This one\'s for you.'],
      askCount: 12,
      category: 'Dinner',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Goa 3-Day Itinerary',
      hooks: const ['Dreaming of Goa?', 'Sun, sand, and...', "Don't miss this!"],
      scripts: const ['Hook: "3 days in Goa, no stress."', 'Day 1: North Goa beaches.', 'Day 2: Old Goa + cafes.', 'Day 3: South Goa sunset + market.'],
      captions: const ['Your 3-day Goa plan 🌴 Save this.', 'Goa itinerary that balances chill + explore.'],
      askCount: 8,
      category: 'Travel',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Beginner Home Workout',
      hooks: const ['Gym routine share karo', 'No equipment needed', 'Feel the burn'],
      scripts: const ['Hook: "Shuru kahaan se karein?"', 'Warm-up 5 min.', 'Squats / pushups / plank — 3 rounds.', 'CTA: "Save karo, kal try karo."'],
      captions: const ['Beginner home workout 💪 no equipment.', 'Ghar pe start karo — simple routine.'],
      askCount: 15,
      category: 'Fitness',
      language: Language.hinglish,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final ideas = [..._ideas]..sort((a, b) => b.askCount.compareTo(a.askCount));
    return Scaffold(
      appBar: AppBar(title: const Text('Ideas')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Pick an idea and turn it into a post.', style: theme.textTheme.bodyMedium?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 16.h),
            for (final idea in ideas) ...[
              _IdeaDetailCard(idea: idea),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}

class _IdeaDetailCard extends StatelessWidget {
  final TopicIdea idea;
  const _IdeaDetailCard({required this.idea});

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
                Expanded(child: Text(idea.name, style: theme.textTheme.titleLarge?.copyWith(fontSize: 18.sp))),
                SizedBox(width: 8.w),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                  decoration: BoxDecoration(color: const Color(0xFFA898FF).withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999.r)),
                  child: Text('${idea.askCount} asks', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFA898FF), fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Text('Hook options', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 8.h),
            Wrap(spacing: 8.w, runSpacing: 8.h, children: idea.hooks.map((h) => Chip(label: Text(h, style: TextStyle(fontSize: 12.sp)), backgroundColor: const Color(0xFF3A346B), side: BorderSide.none, padding: EdgeInsets.symmetric(horizontal: 4.w))).toList()),
            SizedBox(height: 12.h),
            Text('Script preview', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 6.h),
            ...idea.scripts.take(3).map((s) => Padding(
                  padding: EdgeInsets.only(bottom: 6.h),
                  child: Text('• $s', style: theme.textTheme.bodyMedium),
                )),
            SizedBox(height: 6.h),
            Text('Caption', style: theme.textTheme.bodySmall?.copyWith(color: const Color(0xFFB3ACD6))),
            SizedBox(height: 6.h),
            Text(idea.captions.first, style: theme.textTheme.bodyMedium),
            SizedBox(height: 14.h),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.push('/share-card'),
                  style: OutlinedButton.styleFrom(minimumSize: Size.fromHeight(44.h), side: const BorderSide(color: Color(0xFFA898FF)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r))),
                  child: const Text('Share card'),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added "${idea.name}" to plan (demo).')));
                    context.go('/plan');
                  },
                  child: const Text('Add to plan'),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
