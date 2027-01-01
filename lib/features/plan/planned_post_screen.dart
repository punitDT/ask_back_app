import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PlannedPostScreen extends StatefulWidget {
  final String day;
  const PlannedPostScreen({super.key, required this.day});
  @override
  State<PlannedPostScreen> createState() => _PlannedPostScreenState();
}

class _PlannedPostScreenState extends State<PlannedPostScreen> {
  bool _posted = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Planned post')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('15-min weeknight dinner', style: theme.textTheme.displayLarge?.copyWith(fontSize: 28.sp)),
            SizedBox(height: 6.h),
            Text('Mon · 7:30 pm · ${_posted ? 'Posted' : 'Not posted'}', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            Card(child: Padding(padding: EdgeInsets.all(16.w), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Note', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
              SizedBox(height: 6.h),
              Text('Shoot in kitchen before dinner rush', style: theme.textTheme.bodyLarge),
            ]))),
            SizedBox(height: 12.h),
            Card(child: Padding(padding: EdgeInsets.all(16.w), child: Text("0-3s: Hook — “You asked for the recipe.”\n3-8s: Ingredients.\n8-20s: Cook steps.\n20-28s: Plate and taste.\n28-30s: CTA — save for weeknights.", style: theme.textTheme.bodyMedium?.copyWith(height: 1.6)))),
            SizedBox(height: 20.h),
            ElevatedButton(onPressed: () { setState(() => _posted = true); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Marked as posted.'))); }, child: Text(_posted ? 'Posted ✓' : 'Mark as posted')),
            SizedBox(height: 10.h),
            OutlinedButton(onPressed: () => context.push('/script/dinner'), child: const Text('Open script')),
          ],
        ),
      ),
    );
  }
}
