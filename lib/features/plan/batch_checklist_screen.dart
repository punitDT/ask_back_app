import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BatchChecklistScreen extends StatefulWidget {
  const BatchChecklistScreen({super.key});
  @override
  State<BatchChecklistScreen> createState() => _BatchChecklistScreenState();
}

class _BatchChecklistScreenState extends State<BatchChecklistScreen> {
  final _done = <String>{};

  static const _items = [
    (id: 'dinner', name: '15-min weeknight dinner', note: '~30s · Kitchen · Hook A'),
    (id: 'goa', name: 'Goa 3-day itinerary', note: '~45s · B-roll + voiceover'),
    (id: 'workout', name: 'Beginner home workout', note: '~40s · Living room · No equipment'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Shoot day')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('3 scripts ready. Check off as you film.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final item in _items) ...[
              Card(child: CheckboxListTile(
                value: _done.contains(item.id),
                onChanged: (v) => setState(() => v == true ? _done.add(item.id) : _done.remove(item.id)),
                title: Text(item.name),
                subtitle: Text(item.note),
                controlAffinity: ListTileControlAffinity.leading,
              )),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 10.h),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Scripts exported (demo).'))); }, child: const Text('Export all scripts (PDF)')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/prompter/dinner'), child: const Text('Open prompter for next')),
          ],
        ),
      ),
    );
  }
}
