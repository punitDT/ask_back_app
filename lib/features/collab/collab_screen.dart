import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class CollabScreen extends ConsumerWidget {
  const CollabScreen({super.key});

  // Canned reply templates per spec
  static const List<Map<String, String>> _replyTemplates = const [
    {'lang': 'EN', 'text': 'Making this next! 👀'},
    {'lang': 'EN', 'text': 'Almost ready, stay tuned!'},
    {'lang': 'HI', 'text': 'बनाने वाला next! 👀'},
    {'lang': 'HI', 'text': 'बनने को तैयार, wait karo!'},
    {'lang': 'Hinglish', 'text': 'Banane wali next! 👀'},
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Collab'),
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Editor brief section
            const Text(
              'Editor brief',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _EditorBriefForm(),
            const SizedBox(height: 24),

            // Share link section
            const Text(
              'Share link',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _ShareLinkForm(),
            const SizedBox(height: 24),

            // Output languages multi-select
            const Text(
              'Output languages',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _OutputLanguagesSelector(),
            const SizedBox(height: 24),

            // Reply templates
            const Text(
              'Reply templates',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ..._replyTemplates.map((template) => _ReplyTemplateChip(template: template)),
          ],
        ),
      ),
    );
  }
}

class _EditorBriefForm extends StatelessWidget {
  const _EditorBriefForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Title', style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              decoration: const InputDecoration(
                hintText: 'e.g. 15-min paneer bhurji',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Hook', style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              decoration: const InputDecoration(
                hintText: 'e.g. You asked for the recipe',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Shot list', style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Derived from script beats',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Caption', style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Multi-language captions',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareLinkForm extends StatelessWidget {
  const _ShareLinkForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Share link token', style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12)),
            const SizedBox(height: 4),
            TextField(
              decoration: const InputDecoration(
                hintText: 'askback.app/i/{token}',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            const Text('Expires in 14 days', style: TextStyle(color: Color(0xFF6B6490), fontSize: 10)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Generate share link'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutputLanguagesSelector extends StatelessWidget {
  const _OutputLanguagesSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = [Language.en, Language.hi, Language.hinglish];

    return Wrap(
      spacing: 8,
      children: languages.map((lang) => _LanguageTag(language: lang)).toList(),
    );
  }
}

class _LanguageTag extends StatelessWidget {
  final Language language;
  const _LanguageTag({required this.language, super.key});

  @override
  Widget build(BuildContext context) {
    final langNames = {
      Language.en: 'EN',
      Language.hi: 'HI',
      Language.hinglish: 'Hinglish',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFF332E50),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        langNames[language]!,
        style: const TextStyle(color: Colors.white, fontSize: 11),
      ),
    );
  }
}

class _ReplyTemplateChip extends StatelessWidget {
  final Map<String, String> template;
  const _ReplyTemplateChip({required this.template, super.key});

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text('${template['lang']}: ${template['text']}'),
      selected: false,
      onSelected: (_) {},
      selectedColor: Color(0xFFA898FF),
      backgroundColor: Color(0xFF221C40),
      labelStyle: const TextStyle(color: Color(0xFFB3ACD6)),
    );
  }
}
