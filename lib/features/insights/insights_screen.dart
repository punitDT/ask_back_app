import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  // Sample analysis run history
  static const List<Map<String, dynamic>> _analysisHistory = const [
    {
      'date': 'Dec 30, 2026',
      'commentsAnalyzed': 45,
      'ideasGenerated': 12,
      'languages': {'en': 60, 'hi': 40},
    },
    {
      'date': 'Dec 23, 2026',
      'commentsAnalyzed': 38,
      'ideasGenerated': 9,
      'languages': {'en': 70, 'hi': 30},
    },
    {
      'date': 'Dec 16, 2026',
      'commentsAnalyzed': 52,
      'ideasGenerated': 15,
      'languages': {'en': 50, 'hi': 50},
    },
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Analysis history:',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _analysisHistory.length,
                itemBuilder: (context, index) {
                  final run = _analysisHistory[index];
                  return Card(
                    color: const Color(0xFF221C40),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.analytics, color: Colors.green),
                      title: Text(
                        run['date'] as String,
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        '${run['commentsAnalyzed']} comments • ${run['ideasGenerated']} ideas',
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            // Language mix bars summary
            const Text(
              'Language distribution (last 30 days):',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            _LanguageBar(language: 'EN', percentage: 60),
            _LanguageBar(language: 'Hindi', percentage: 40),
          ],
        ),
      ),
    );
  }
}

class _LanguageBar extends StatelessWidget {
  final String language;
  final int percentage;
  const _LanguageBar({required this.language, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              language,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
          Expanded(
            flex: percentage,
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: language == 'EN' ? Colors.green : Colors.blue,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(4)),
              ),
            ),
          ),
          Expanded(
            child: Text(
              '${percentage}%',
              style: const TextStyle(color: Colors.white70, fontSize: 12),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}