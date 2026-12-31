import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class ShareCardScreen extends ConsumerWidget {
  const ShareCardScreen({super.key});

  // Color indices per spec: violet / coral / ink
  static const List<String> _colorOptions = ['Violet (accent)', 'Coral', 'Ink'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share card'),
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Render options',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _colorOptions.map((color) => _ColorOption(label: color)).toList(),
            ),
            const SizedBox(height: 24),

            const Text(
              'Share card preview',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _ShareCardPreview(),
            const SizedBox(height: 24),

            const Text(
              'Save & share',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _SaveShareActions(),
          ],
        ),
      ),
    );
  }
}

class _ColorOption extends StatelessWidget {
  final String label;
  const _ColorOption({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    final colorMap = {
      'Violet (accent)': Color(0xFFA898FF),
      'Coral': Color(0xFFFFB38A),
      'Ink': Color(0xFF130F26),
    };
    final color = colorMap[label] ?? Colors.grey;

    return FilterChip(
      label: Text(label),
      selected: false,
      onSelected: (_) {},
      selectedColor: color,
      backgroundColor: Color(0xFF221C40),
      labelStyle: TextStyle(
        color: color,
        fontSize: 11,
      ),
    );
  }
}

class _ShareCardPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Placeholder for the RepaintBoundary share card render
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: const Icon(Icons.reply, color: Color(0xFFB3ACD6), size: 64),
      ),
    );
  }
}

class _SaveShareActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {},
          child: const Text('Save image'),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Share'),
        ),
      ],
    );
  }
}
