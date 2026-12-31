import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/services/analysis_service.dart';
import 'package:ask_back_app/core/utils/spam_heuristics.dart';

class ConnectScreen extends ConsumerWidget {
  const ConnectScreen({super.key});

  // Simulated connected accounts per spec
  static const List<String> _platforms = ['Instagram', 'YouTube', 'TikTok'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analysisService = AnalysisService();

    return Scaffold(
      body: Stack(
        children: [
          ColoredBox(
            color: AppTheme.darkTheme.colorScheme.background,
            child: null,
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                const Text(
                  'Connect & Analyse',
                  style: TextStyle(
                    color: Color(0xFFE4E2FF),
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Connected accounts toggles
                ..._platforms.map((platform) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      // Toggle switch - simplified
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text(platform),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Connected status indicator
                      const Icon(Icons.check, color: Color(0xFFA898FF), size: 20),
                    ],
                  ),
                )),

                const SizedBox(height: 32),

                // Add comments section
                const Text(
                  'Add comments',
                  style: TextStyle(
                    color: Color(0xFFB3ACD6),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  maxLines: 5,
                  decoration: InputDecoration(
                    hintText: 'Paste comments one-per-line',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: 'Optional post link (IG reel/p, YT watch/shorts, youtu.be)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Analyse button
                ElevatedButton(
                  onPressed: () {
                    // TODO: Trigger analysis pipeline
                    Navigator.pushNamed(context, '/today');
                  },
                  child: const Text('Analyse'),
                ),
                const SizedBox(height: 32),

                // Spam review note
                const Text(
                  'Spam comments will be filtered automatically using heuristics '
                  '(promo/crypto/follow-for-follow/emoji-only).',
                  style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
