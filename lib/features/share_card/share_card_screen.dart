import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class ShareCardScreen extends ConsumerWidget {
  const ShareCardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share Card'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Text(
          'Shareable story cards output',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ),
    );
  }
}