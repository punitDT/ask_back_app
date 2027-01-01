import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddCommentsScreen extends StatefulWidget {
  const AddCommentsScreen({super.key});
  @override
  State<AddCommentsScreen> createState() => _AddCommentsScreenState();
}

class _AddCommentsScreenState extends State<AddCommentsScreen> {
  final _link = TextEditingController(text: 'instagram.com/reel/C9xK2mPq');
  final _comments = TextEditingController(text: 'recipe please 🙏\nplzz full recipe\nwhich oil did you use?\nGoa me kahan stay kiya?\n3 day itinerary share karo\nis this beginner friendly?\nhow many days a week?');
  bool _loading = false;

  @override
  void dispose() {
    _link.dispose();
    _comments.dispose();
    super.dispose();
  }

  Future<void> _analyse() async {
    if (_comments.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Paste at least one comment.')));
      return;
    }
    setState(() => _loading = true);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const _AnalyzingDialog(),
    );
    if (!mounted) return;
    setState(() => _loading = false);
    context.go('/today');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Add comments')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Paste a post link, or the comments themselves (one per line).', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 18.h),
            Text('Post link (optional)', style: theme.textTheme.bodySmall),
            SizedBox(height: 6.h),
            TextField(controller: _link, decoration: const InputDecoration(hintText: 'https://instagram.com/reel/...')),
            SizedBox(height: 16.h),
            Text('Comments', style: theme.textTheme.bodySmall),
            SizedBox(height: 6.h),
            TextField(
              controller: _comments,
              minLines: 8,
              maxLines: 12,
              decoration: const InputDecoration(hintText: 'recipe please...\nwhich place is this?'),
            ),
            SizedBox(height: 20.h),
            ElevatedButton(onPressed: _loading ? null : _analyse, child: Text(_loading ? 'Analysing...' : 'Analyse')),
          ],
        ),
      ),
    );
  }
}

class _AnalyzingDialog extends StatefulWidget {
  const _AnalyzingDialog();
  @override
  State<_AnalyzingDialog> createState() => _AnalyzingDialogState();
}

class _AnalyzingDialogState extends State<_AnalyzingDialog> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1600), () {
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(22.w),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Reading comments', style: theme.textTheme.titleLarge),
          SizedBox(height: 10.h),
          Text('Removing spam, detecting language, grouping repeat requests…', style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          SizedBox(height: 18.h),
          const LinearProgressIndicator(value: 0.68),
          SizedBox(height: 18.h),
          Wrap(spacing: 10.w, runSpacing: 10.h, children: const [
            _Stat(n: '214', l: 'Comments scanned'),
            _Stat(n: '18', l: 'Spam removed'),
            _Stat(n: '3', l: 'Topic clusters'),
            _Stat(n: 'HI + EN', l: 'Languages'),
          ]),
        ]),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String n;
  final String l;
  const _Stat({required this.n, required this.l});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 120.w,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(n, style: theme.textTheme.titleLarge?.copyWith(fontSize: 20.sp)),
        SizedBox(height: 2.h),
        Text(l, style: theme.textTheme.bodySmall),
      ]),
    );
  }
}
