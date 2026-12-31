import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  // Three onboarding slides per spec
  static const List<Map<String, dynamic>> _slides = const [
    {
      'title': 'Real comments',
      'body': '“recipe please 🙏”, “which city is this?”, “gym routine share karo”'
    },
    {
      'title': 'Clustered topics',
      'body': 'weeknight dinner / Goa itinerary / beginner workout'
    },
    {
      'title': 'Outputs',
      'body': 'Hook · Script · Caption · Plan'
    },
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Stack(
        children: [
          // Background theme
          ColoredBox(
            color: AppTheme.darkTheme.colorScheme.background,
            child: null,
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Slides
                  ...List.generate(_slides.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: Text(
                        _slides[index]['title'] as String,
                        style: AppTheme.darkTheme.textTheme.displayLarge,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }),
                  const Spacer(),
                  // CTAs
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/connect'),
                    child: const Text('Get started'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
