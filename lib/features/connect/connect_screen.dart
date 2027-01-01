import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ConnectScreen extends ConsumerStatefulWidget {
  const ConnectScreen({super.key});

  @override
  ConsumerState<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends ConsumerState<ConnectScreen> {
  final _controller = TextEditingController();
  final Map<String, bool> _connected = {
    'Instagram': false,
    'YouTube': false,
    'TikTok': false,
  };

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _analyze() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Paste a few comments first (or use sample).')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Comments saved. Showing sample analysis on Today.')),
    );
    context.go('/today');
  }

  void _loadSample() {
    _controller.text = [
      'Recipe please 🙏',
      'which city is this?',
      'gym routine share karo',
      'Quick dinner idea?',
      'Goa plan for 3 days?',
      'Beginner workout at home?',
    ].join('\n');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Add comments')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Paste comments from your posts. We analyze on-device.',
                style: theme.textTheme.bodyLarge?.copyWith(color: const Color(0xFFB3ACD6)),
              ),
              SizedBox(height: 16.h),
              Card(
                child: Column(
                  children: [
                    for (final entry in _connected.entries) ...[
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 2.h),
                        title: Text(entry.key, style: theme.textTheme.bodyLarge),
                        subtitle: Text(
                          entry.value ? 'Connected (demo)' : 'Not connected (demo)',
                          style: theme.textTheme.bodySmall,
                        ),
                        value: entry.value,
                        onChanged: (v) => setState(() => _connected[entry.key] = v),
                      ),
                      if (entry.key != 'TikTok') Divider(height: 1.h, indent: 16.w, endIndent: 16.w),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              Text('Paste comments (one per line)', style: theme.textTheme.bodyMedium),
              SizedBox(height: 8.h),
              TextField(
                controller: _controller,
                minLines: 6,
                maxLines: 10,
                style: theme.textTheme.bodyMedium,
                decoration: const InputDecoration(
                  hintText: 'recipe please...\nwhich place is this?\nhow to start?',
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _loadSample,
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size.fromHeight(48.h),
                        side: const BorderSide(color: Color(0xFFA898FF)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      ),
                      child: const Text('Use sample'),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _analyze,
                      child: const Text('Analyze'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                'No real social login in this build. Data stays on your device.',
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
