import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';
import 'package:ask_back_app/domain/models/topic_idea.dart';
import 'package:ask_back_app/domain/models/plan_item.dart';

class PlanScreen extends ConsumerWidget {
  const PlanScreen({super.key});

  // Best time suggestion heuristics per spec
  static Map<String, String> _bestTimeSuggestions() {
    return {
      'Food': '19:30–20:30 IST (evening dinner slot)',
      'Travel': '18:00 (late afternoon)',
      'Fitness': '08:00 (morning energy)',
      'Other': 'Anytime slot',
    };
  }

  // Day names
  static const List<String> _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plan'),
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
      ),
      body: Column(
        children: [
          // Best time suggestion note
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: _BestTimeNote(),
          ),
          // Day selector chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: _dayNames.map((day) => _DayChip(day: day)).toList(),
            ),
          ),
          const Divider(height: 1),
          // Plan items list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: 7, // one per day
              itemBuilder: (context, index) {
                return _PlanItemCard(day: _dayNames[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.calendar_today),
      ),
    );
  }
}

class _BestTimeNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final suggestions = _bestTimeSuggestions();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Best time suggestion (local heuristic):',
          style: TextStyle(
            color: Color(0xFFB3ACD6),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 16,
          children: suggestions.entries.map((entry) => Chip(
            label: Text(entry.key),
            avatar: const Icon(Icons.schedule, size: 16),
            backgroundColor: Color(0xFF221C40),
            labelStyle: TextStyle(
              color: entry.value.contains('IST') || entry.value.contains('08:00')
                  ? Color(0xFFFFFFFF)
                  : Color(0xFF1A0F26),
            ),
          ))).toList(),
        ),
      ],
    );
  }
}

class _DayChip extends StatelessWidget {
  final String day;
  const _DayChip({required this.day});

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(day),
      selected: false,
      onSelected: (_) {},
      selectedColor: Color(0xFFA898FF),
      backgroundColor: Color(0xFF221C40),
      labelStyle: const TextStyle(color: Color(0xFFB3ACD6)),
    );
  }
}

class _PlanItemCard extends StatelessWidget {
  final String day;
  const _PlanItemCard({required this.day, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          day,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.schedule, color: Color(0xFFB3ACD6)),
        onTap: () {
          // TODO: Open plan detail for this day
        },
      ),
    );
  }
}
