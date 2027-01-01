import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ask_back_app/data/seed/sample_data.dart';

class PrompterScreen extends StatefulWidget {
  final String ideaId;
  const PrompterScreen({super.key, required this.ideaId});
  @override
  State<PrompterScreen> createState() => _PrompterScreenState();
}

class _PrompterScreenState extends State<PrompterScreen> {
  final _scroll = ScrollController();
  Timer? _timer;
  bool _playing = false;
  double _speed = 1.2; // normal

  @override
  void dispose() {
    _timer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _playing = !_playing);
    _timer?.cancel();
    if (_playing) {
      _timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
        if (!_scroll.hasClients) return;
        final max = _scroll.position.maxScrollExtent;
        final next = (_scroll.offset + _speed).clamp(0.0, max);
        _scroll.jumpTo(next);
        if (next >= max) _toggle();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final idea = ideaById(widget.ideaId);
    final lines = idea.script.split('\n').where((l) => l.trim().isNotEmpty).map((l) => l.replaceFirst(RegExp(r'^\d+-?\d*s?:\s*'), '')).join('\n\n');
    return Scaffold(
      appBar: AppBar(title: const Text('Prompter')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Scroll while you talk.', style: theme.textTheme.bodySmall),
            SizedBox(height: 12.h),
            Wrap(spacing: 8.w, children: [
              ChoiceChip(label: const Text('Slow'), selected: _speed == 0.6, onSelected: (_) => setState(() => _speed = 0.6)),
              ChoiceChip(label: const Text('Normal'), selected: _speed == 1.2, onSelected: (_) => setState(() => _speed = 1.2)),
              ChoiceChip(label: const Text('Fast'), selected: _speed == 2.0, onSelected: (_) => setState(() => _speed = 2.0)),
            ]),
            SizedBox(height: 14.h),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(18.w),
                decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(20.r), border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.3))),
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: Text(lines, style: theme.textTheme.titleLarge?.copyWith(fontSize: 24.sp, height: 1.6, fontWeight: FontWeight.w700)),
                ),
              ),
            ),
            SizedBox(height: 14.h),
            ElevatedButton.icon(onPressed: _toggle, icon: Icon(_playing ? Icons.pause : Icons.play_arrow), label: Text(_playing ? 'Pause' : 'Play')),
          ]),
        ),
      ),
    );
  }
}
