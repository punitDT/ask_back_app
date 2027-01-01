import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class ShareCardScreen extends StatefulWidget {
  final String ideaId;
  const ShareCardScreen({super.key, required this.ideaId});
  @override
  State<ShareCardScreen> createState() => _ShareCardScreenState();
}

class _ShareCardScreenState extends State<ShareCardScreen> {
  int _color = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = ideaById(widget.ideaId);
    final palettes = [
      (bg: const Color(0xFFC4B5FF), fg: const Color(0xFF130F26), label: 'Violet'),
      (bg: const Color(0xFFFFB38A), fg: const Color(0xFF130F26), label: 'Coral'),
      (bg: const Color(0xFF130F26), fg: const Color(0xFFF4F2FF), label: 'Ink'),
    ];
    final p = palettes[_color];
    return Scaffold(
      appBar: AppBar(title: const Text('Share card')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Export a square for Stories or carousel.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 14.h),
            Wrap(spacing: 8.w, children: [
              for (int i = 0; i < palettes.length; i++)
                ChoiceChip(label: Text(palettes[i].label), selected: _color == i, onSelected: (_) => setState(() => _color = i)),
            ]),
            SizedBox(height: 16.h),
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(color: p.bg, borderRadius: BorderRadius.circular(24.r)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${idea.askCount} PEOPLE ASKED', style: theme.textTheme.bodySmall?.copyWith(color: p.fg.withValues(alpha: 0.7), fontWeight: FontWeight.w700, letterSpacing: 1.1)),
                  SizedBox(height: 14.h),
                  Text(idea.name, style: theme.textTheme.displayLarge?.copyWith(color: p.fg, fontSize: 30.sp, height: 1.1)),
                  SizedBox(height: 16.h),
                  Text('"${idea.sampleComments.first}"', style: theme.textTheme.bodyLarge?.copyWith(color: p.fg.withValues(alpha: 0.9))),
                  const Spacer(),
                  Text('@tom.creates · AskBack', style: theme.textTheme.bodySmall?.copyWith(color: p.fg.withValues(alpha: 0.8), fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
            SizedBox(height: 20.h),
            ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Image saved (demo).'))); }, child: const Text('Save image')),
            SizedBox(height: 10.h),
            OutlinedButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: idea.captions['en'] ?? ''));
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Caption copied.')));
              },
              child: const Text('Copy caption'),
            ),
          ],
        ),
      ),
    );
  }
}
