import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class ScriptScreen extends StatefulWidget {
  final String ideaId;
  const ScriptScreen({super.key, required this.ideaId});
  @override
  State<ScriptScreen> createState() => _ScriptScreenState();
}

class _ScriptScreenState extends State<ScriptScreen> {
  String _lang = 'en';
  late final TextEditingController _script;
  late final TextEditingController _caption;
  SampleIdea? _idea;

  @override
  void initState() {
    super.initState();
    _idea = ideaById(widget.ideaId);
    _script = TextEditingController(text: _idea!.script);
    _caption = TextEditingController(text: _idea!.captions['en']);
  }

  @override
  void dispose() {
    _script.dispose();
    _caption.dispose();
    super.dispose();
  }

  void _setLang(String lang) {
    setState(() {
      _lang = lang;
      _caption.text = _idea!.captions[lang] ?? _idea!.captions['en'] ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = _idea!;
    return Scaffold(
      appBar: AppBar(title: const Text('Script')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text(idea.name, style: theme.textTheme.titleLarge),
            SizedBox(height: 4.h),
            Text('Edit beats before you shoot. Switch language for caption.', style: theme.textTheme.bodySmall),
            SizedBox(height: 14.h),
            Wrap(spacing: 8.w, runSpacing: 8.h, children: [
              ChoiceChip(label: const Text('English'), selected: _lang == 'en', onSelected: (_) => _setLang('en')),
              ChoiceChip(label: const Text('Hindi'), selected: _lang == 'hi', onSelected: (_) => _setLang('hi')),
              ChoiceChip(label: const Text('Hinglish'), selected: _lang == 'hinglish', onSelected: (_) => _setLang('hinglish')),
            ]),
            SizedBox(height: 16.h),
            Text('Script beats', style: theme.textTheme.bodySmall),
            SizedBox(height: 6.h),
            TextField(controller: _script, minLines: 6, maxLines: 10),
            SizedBox(height: 16.h),
            Text('Caption', style: theme.textTheme.bodySmall),
            SizedBox(height: 6.h),
            TextField(controller: _caption, minLines: 3, maxLines: 5),
            SizedBox(height: 20.h),
            ElevatedButton(onPressed: () => context.push('/prompter/${idea.id}'), child: const Text('Practice in prompter')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/share-card/${idea.id}'), child: const Text('Share card')),
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: _caption.text));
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
