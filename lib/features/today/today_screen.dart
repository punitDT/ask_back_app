import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:ask_back_app/domain/services/analysis_service.dart';

class TodayScreen extends ConsumerWidget {
  TodayScreen({super.key});

  // Sample data for weeknight dinner, Goa itinerary, beginner workout
  final List<TopicIdea> _sampleIdeas = [
    TopicIdea(
      name: '15-Minute Weeknight Dinner',
      hooks: const [
        'Recipe please 🙏',
        'Quick and delicious',
        'Family favorite',
      ],
      scripts: const [
        'Heat oil in a pan...',
        'Add vegetables...',
        'Serve hot with rice.',
      ],
      captions: const [
        'Dinner in 15 minutes! 🍽️',
        'Quick and tasty weeknight meal.',
      ],
      askCount: 12,
      category: 'Dinner',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Goa 3-Day Itinerary',
      hooks: const [
        'Dreaming of Goa?',
        'Sun, sand, and...',
        'Don\'t miss this!',
      ],
      scripts: const [
        'Day 1: Beach time...',
        'Day 2: Old Goa exploration...',
        'Day 3: Night market fun...',
      ],
      captions: const [
        'Your ultimate Goa guide! 🌴',
        '3 days of paradise.',
      ],
      askCount: 8,
      category: 'Travel',
      language: Language.en,
    ),
    TopicIdea(
      name: 'Beginner Home Workout',
      hooks: const [
        'Gym routine share karo',
        'No equipment needed',
        'Feel the burn',
      ],
      scripts: const [
        'Warm up for 5 minutes...',
        'Squats: 3 sets of 12...',
        'Cool down and stretch.',
      ],
      captions: const [
        'Get fit at home! 💪',
        'Beginner-friendly workout.',
      ],
      askCount: 15,
      category: 'Fitness',
      language: Language.en,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today\'s Ideas'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Ranked content ideas from your comments:',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _sampleIdeas.length,
                itemBuilder: (context, index) {
                  final idea = _sampleIdeas[index];
                  return Card(
                    color: const Color(0xFF221C40),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${index + 1}. ${idea.name}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Chip(
                                label: Text(
                                  idea.language.displayName,
                                  style: const TextStyle(color: Colors.green, fontSize: 12),
                                ),
                                backgroundColor: Colors.green.withOpacity(0.2),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Hooks
                          Wrap(
                            spacing: 4,
                            children: List.generate(
                              idea.hooks.length,
                              (hookIndex) => Chip(
                                label: Text(
                                  idea.hooks[hookIndex],
                                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                                ),
                                backgroundColor: Colors.blue.withOpacity(0.2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Category and ask count
                          Text(
                            'Category: ${idea.category} | Asks: ${idea.askCount}',
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}