import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  // Seed topics per spec (used when no data available)
  static const List<TopicIdea> _seedTopics = const [
    TopicIdea(
      id: 'topic_1',
      name: '15-min weeknight dinner',
      category: 'Food',
      askCount: 12,
      sampleCommentIds: ['comment_1', 'comment_2', 'comment_3'],
      hooks: ['You keep asking for the recipe. Here it is in under 15 minutes.',
        'Busy weeknight? This paneer bhurji is done before the rice.'],
      script: '',
      captions: {Language.en: '15-min paneer bhurji you kept asking for 🍳 #weeknightdinner #indianfood'},
      sourcePostId: '',
      createdAt: DateTime.now(),
    ),
    TopicIdea(
      id: 'topic_2',
      name: 'Goa 3-day itinerary',
      category: 'Travel',
      askCount: 8,
      sampleCommentIds: ['comment_4', 'comment_5'],
      hooks: ['Where should I go next?', 'Here’s a quick guide to the area.'],
      script: '',
      captions: {Language.en: 'Goa trip planning #travel #india'},
      sourcePostId: '',
      createdAt: DateTime.now(),
    ),
    TopicIdea(
      id: 'topic_3',
      name: 'Beginner home workout',
      category: 'Fitness',
      askCount: 6,
      sampleCommentIds: ['comment_6', 'comment_7'],
      hooks: ['Is this beginner friendly?', 'How many days a week?'],
      script: '',
      captions: {Language.en: 'Beginner home workout #fitness #gym'},
      sourcePostId: '',
      createdAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: ColoredBox(
        color: AppTheme.darkTheme.colorScheme.background,
        child: CustomScrollView(
          slivers: [
            // App bar / header
            SliverAppBar(
              expandedHeight: 200.0,
              floating: true,
              pinned: true,
              backgroundColor: AppTheme.darkTheme.colorScheme.surface,
              foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
              title: const Text('Today'),
            ),
            // Empty state or ranked cards
            SliverList(
              delegate: SliverChildListDelegate([
                _buildEmptyState(),
                const SizedBox(height: 24),
                _buildRankedCards(_seedTopics),
              ]),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/connect'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.comment, size: 64, color: Color(0xFFB3ACD6)),
          const SizedBox(height: 16),
          const Text(
            'No connections or pasted data yet',
            style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 16),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/connect'),
            child: const Text('Connect accounts'),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/connect'),
            child: const Text('Paste comments'),
          ),
        ],
      ),
    );
  }

  Widget _buildRankedCards(List<TopicIdea> topics) {
    return List.generate(topics.length, (index) {
      final topic = topics[index];
      final isTop = index == 0;
      return Card(
        color: isTop ? Color(0xFFA898FF) : Color(0xFF221C40),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListTile(
          title: Text(
            topic.name,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Color(0xFFC4B5FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${topic.askCount} asks',
              style: const TextStyle(
                color: Color(0xFF1A0F26),
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          onTap: () => Navigator.pushNamed(context, '/ideas'),
        ),
      );
    });
  }
}
