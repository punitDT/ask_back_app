import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:ask_back_app/domain/services/analysis_service.dart';

class IdeasScreen extends ConsumerWidget {
  const IdeasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ideas'),
        backgroundColor: AppTheme.darkTheme.colorScheme.primary,
        foregroundColor: AppTheme.darkTheme.colorScheme.onPrimary,
      ),
      body: const Padding(
        padding: EdgeInsets.all(24.0),
        child: Text(
          'Ideas screen - ranked content ideas from comments',
          style: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ),
    );
  }
}