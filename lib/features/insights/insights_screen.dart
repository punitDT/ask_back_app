import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ask_back_app/core/theme/app_theme.dart';

class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  // Range filter options per spec
  static const List<String> _rangeOptions = ['7 days', '30 days'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
        backgroundColor: AppTheme.darkTheme.colorScheme.surface,
        foregroundColor: AppTheme.darkTheme.colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Range selector
            Row(
              children: _rangeOptions.map((range) => _RangeChip(range: range)).toList(),
            ),
            const SizedBox(height: 24),

            // Stats summary
            _StatsSummary(),
            const SizedBox(height: 24),

            // Language mix
            const Text(
              'Language mix',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _LanguageBars(),
            const SizedBox(height: 24),

            // History of analysis runs
            const Text(
              'History',
              style: TextStyle(
                color: Color(0xFFE4E2FF),
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            _AnalysisRunHistory(),
          ],
        ),
      ),
    );
  }
}

class _RangeChip extends StatefulWidget {
  final String range;
  const _RangeChip({required this.range});
  @override
  State<_RangeChip> createState() => _RangeChipState();
}

class _RangeChipState extends State<_RangeChip> {
  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(widget.range),
      selected: false,
      onSelected: (_) {},
      selectedColor: Color(0xFFA898FF),
      backgroundColor: Color(0xFF221C40),
      labelStyle: TextStyle(
        color: Color(0xFFB3ACD6),
      ),
    );
  }
}

class _StatsSummary extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _StatItem(label: 'Comments', value: '1,234'),
        _StatItem(label: 'Unique asks', value: '89'),
        _StatItem(label: 'Topics', value: '12'),
      ],
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFFE4E2FF),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Color(0xFFB3ACD6), fontSize: 12),
        ),
      ],
    );
  }
}

class _LanguageBars extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Simulated language percentages per spec
    final languages = [
      {'language': 'EN', 'percent': 45, 'color': Color(0xFFA898FF)},
      {'language': 'HI', 'percent': 35, 'color': Color(0xFFFFB38A)},
      {'language': 'Hinglish', 'percent': 20, 'color': Color(0xFFC4B5FF)},
    ];

    return Column(
      children: languages.map((lang) => _LanguageBar(
        language: lang['language'] as String,
        percent: lang['percent'] as int,
        color: lang['color'] as Color,
      )).toList(),
    );
  }
}

class _LanguageBar extends StatelessWidget {
  final String language;
  final int percent;
  final Color color;
  const _LanguageBar({required this.language, required this.percent, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                language,
                style: const TextStyle(color: Color(0xFFB3ACD6), fontSize: 12),
              ),
              Text(
                '$percent%',
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          // Progress bar representation
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: Color(0xFF332E50),
              borderRadius: BorderRadius.horizontal(left: Radius.circular(4)),
            ),
            width: 200 * percent / 100,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.horizontal(right: Radius.circular(4)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnalysisRunHistory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Simulated analysis runs per spec
    return List.generate(3, (index) => _HistoryItem(
      runId: 'run_$index',
      date: '${20 + index}-${12}-${31 - index}',
      commentsRead: 200 + index * 50,
      uniqueAsks: 15 + index * 5,
    ));
  }
}

class _HistoryItem extends StatelessWidget {
  final String runId;
  final String date;
  final int commentsRead;
  final int uniqueAsks;
  const _HistoryItem({
    required this.runId,
    required this.date,
    required this.commentsRead,
    required this.uniqueAsks,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF221C40),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(
          'Analysis run — $date',
          style: const TextStyle(color: Color(0xFFE4E2FF)),
        ),
        subtitle: Text(
          '$commentsRead comments read, $uniqueAsks unique asks',
          style: TextStyle(color: Color(0xFF6B6490), fontSize: 12),
        ),
        onTap: () {
          // TODO: Navigate to Ideas filtered to this run
        },
      ),
    );
  }
}
