import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class CollabScreen extends StatelessWidget {
  const CollabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = sampleIdeas.first;
    final brief = '''
AskBack editor brief

Title: ${idea.name}
Hook: ${idea.hooks.first}

Shots:
1) Ingredients spread
2) Pan close-ups
3) Cooking steps
4) Plate reveal + taste reaction

Caption:
${idea.captions['en']}
'''.trim();

    return Scaffold(
      appBar: AppBar(title: const Text('Brief for editor')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Auto-filled from this idea. Send it to your editor or VA.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            _section(context, 'Title', idea.name),
            _section(context, 'Hook', idea.hooks.first),
            _section(context, 'Shots', '1) Ingredients spread\n2) Pan close-ups\n3) Cooking steps\n4) Plate reveal + taste reaction'),
            _section(context, 'Caption + hashtags', idea.captions['en'] ?? ''),
            SizedBox(height: 12.h),
            ElevatedButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: brief));
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Brief copied.')));
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy brief'),
            ),
            SizedBox(height: 10.h),
            OutlinedButton.icon(onPressed: () => context.push('/share-link/${idea.id}'), icon: const Icon(Icons.link), label: const Text('Share link')),
            SizedBox(height: 10.h),
            OutlinedButton.icon(onPressed: () => context.push('/output-languages'), icon: const Icon(Icons.translate), label: const Text('Output languages')),
            SizedBox(height: 10.h),
            OutlinedButton.icon(onPressed: () => context.push('/reply-templates'), icon: const Icon(Icons.reply), label: const Text('Reply templates')),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label.toUpperCase(), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w800, letterSpacing: 0.6)),
            SizedBox(height: 6.h),
            Text(value, style: theme.textTheme.bodyLarge?.copyWith(height: 1.45)),
          ]),
        ),
      ),
    );
  }
}
