import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';

class IdeasScreen extends ConsumerWidget {
  const IdeasScreen({super.key});

  // Seed topics for demo mode per spec
  static const List<TopicIdea> _seedTopics = const [
    TopicIdea(
      id: 'topic_1',
      name: '15-min weeknight dinner',
      category: 'Food',
      askCount: 12,
      sampleCommentIds: ['comment_1', 'comment_2', 'comment_3'],
      hooks: ['You keep asking for the recipe. Here it is in under 15 minutes.',
        'Busy weeknight? This paneer bhurji is done before the rice.'],
      script: '''0-3s: Say the hook — "You asked for the recipe."
3-8s: Show ingredients on the counter.
8-20s: Cook steps: onions → spices → paneer → finish.
20-28s: Plate and taste.
28-30s: "Save this for busy weeknights."''',
      captions: {
        Language.en: '15-min paneer bhurji you kept asking for 🍳 #weeknightdinner #indianfood',
        Language.hi: '15-min paneer bhurji jise pooch rahe the 🍳 पूरी रेसिपी #weeknightdinner #indianfood',
        Language.hinglish: '15-min paneer bhurji jo pooch rahe the 🍳 full recipe in hindi',
      },
      sourcePostId: 'Paneer bhurji reel',
    ),
    TopicIdea(
      id: 'topic_2',
      name: 'Goa 3-day itinerary',
      category: 'Travel',
      askCount: 8,
      sampleCommentIds: ['comment_4', 'comment_5'],
      hooks: ['Where should I go next?', 'Here’s a quick guide to the area.'],
      script: '',
      captions: {
        Language.en: 'Goa trip planning #travel #india',
      },
      sourcePostId: '',
    ),
    TopicIdea(
      id: 'topic_3',
      name: 'Beginner home workout',
      category: 'Fitness',
      askCount: 6,
      sampleCommentIds: ['comment_6', 'comment_7'],
      hooks: ['Is this beginner friendly?', 'How many days a week?'],
      script: '',
      captions: {
        Language.en: 'Beginner home workout #fitness #gym',
      },
      sourcePostId: '',
    ),
  ];

  // Filter chips
  static const List<String> _filterOptions = ['All', 'Food', 'Travel', 'Fitness'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Column(
        children: [
          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: _filterOptions.map((filter) => _FilterChip(
                label: filter,
                isSelected: filter == 'All',
                onSelected: (_) {},
              )).toList(),
            ),
          ),
          const Divider(height: 1),
          // Topics list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _seedTopics.length,
              itemBuilder: (context, index) {
                final topic = _seedTopics[index];
                return _TopicCard(topic: topic);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final Function(bool) onSelected;
  const _FilterChip({required this.label, required this.isSelected, required this.onSelected});
  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(widget.label),
      selected: widget.isSelected,
      onSelected: widget.onSelected,
      selectedColor: Color(0xFFA898FF),
      backgroundColor: Color(0xFF221C40),
      labelStyle: TextStyle(
        color: widget.isSelected ? Color(0xFF1A0F26) : Color(0xFFB3ACD6),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final TopicIdea topic;
  const _TopicCard({required this.topic, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _categoryColor(topic.category),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                topic.category,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Ask count
            Row(
              children: [
                const Icon(Icons.remove, size: 16, color Color(0xFFB3ACD6)),
                const SizedBox(width: 4),
                Text(
                  '${topic.askCount} asks',
                  style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Hooks as chips
            Wrap(
              runAlignment: WrapAlignment.start,
              children: topic.hooks.map((hook) => _HookChip(hook: hook)).toList(),
            ),
            const SizedBox(height: 8),
            // Sample comments preview
            Text(
              '${topic.sampleCommentIds.length} sample comments',
              style: TextStyle(color: Color(0xFF6B6490), fontSize: 12),
            ),
            const SizedBox(height: 8),
            // Open script button
            ElevatedButton.icon(
              onPressed: () => _showScriptDialog(context, topic),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open script'),
            ),
            const SizedBox(height: 8),
            // Add to plan button
            ElevatedButton(
              onPressed: () {
                // TODO: Add to plan
              },
              child: const Text('Add to plan'),
            ),
          ],
        ),
      ),
    );
  }

  Color _categoryColor(String category) {
    switch (category) {
      case 'Food':
        return Color(0xFFFFB38A); // coral
      case 'Travel':
        return Color(0xFFA898FF); // accent
      case 'Fitness':
        return Color(0xFFB3ACD6); // muted
      default:
        return Color(0xFFE4E2FF);
    }
  }

  void _showScriptDialog(BuildContext context, TopicIdea topic) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(topic.name),
        content: SingleChildScrollView(
          child: Text(topic.script),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _HookChip extends StatelessWidget {
  final String hook;
  const _HookChip({required this.hook, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: Color(0xFFA898FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        hook,
        style: const TextStyle(
          color: Color(0xFF1A0F26),
          fontSize: 11,
        ),
      ),
    );
  }
}
