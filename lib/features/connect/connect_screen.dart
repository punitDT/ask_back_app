import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class ConnectScreen extends ConsumerWidget {
  const ConnectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Social Accounts'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Paste comments from your social media posts below:',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: const [
      // Instagram comments
      ListTile(
        leading: Icon(Icons.camera_alt, color: Colors.white70),
        title: Text('Instagram', style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.login, color: Colors.green),
      ),
      Divider(color: Color(0xFF333047)),
      // YouTube comments
      ListTile(
        leading: Icon(Icons.play_arrow, color: Colors.white70),
        title: Text('YouTube', style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.login, color: Colors.red),
      ),
      Divider(color: Color(0xFF333047)),
      // TikTok comments
      ListTile(
        leading: Icon(Icons.music_note, color: Colors.white70),
        title: Text('TikTok', style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.login, color: Colors.blue),
      ),
    ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Trigger analysis
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Analysis triggered')),
                );
              },
              icon: const Icon(Icons.analytics),
              label: const Text('Analyze Comments'),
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