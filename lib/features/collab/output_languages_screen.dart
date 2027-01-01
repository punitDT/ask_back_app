import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OutputLanguagesScreen extends StatefulWidget {
  const OutputLanguagesScreen({super.key});
  @override
  State<OutputLanguagesScreen> createState() => _OutputLanguagesScreenState();
}

class _OutputLanguagesScreenState extends State<OutputLanguagesScreen> {
  final Set<String> _selected = {'English', 'Hindi'};
  static const _languages = ['English', 'Hindi', 'Hinglish', 'Tamil'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Languages')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Default languages for hooks, scripts, and captions.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final lang in _languages) ...[
              Card(
                color: _selected.contains(lang) ? theme.colorScheme.primary.withValues(alpha: 0.14) : null,
                child: CheckboxListTile(
                  value: _selected.contains(lang),
                  onChanged: (v) => setState(() => v == true ? _selected.add(lang) : _selected.remove(lang)),
                  title: Text(lang),
                  subtitle: Text(lang == 'English' ? 'Primary' : lang == 'Hindi' ? 'Also generate' : 'Optional'),
                ),
              ),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 12.h),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Language defaults saved.'))); Navigator.pop(context); }, child: const Text('Save defaults')),
          ],
        ),
      ),
    );
  }
}
