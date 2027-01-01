import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GoProScreen extends StatefulWidget {
  const GoProScreen({super.key});
  @override
  State<GoProScreen> createState() => _GoProScreenState();
}

class _GoProScreenState extends State<GoProScreen> {
  bool _yearly = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Go Pro')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Unlimited analyses, saved history, collab links, and extra languages.', style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 20.h),
            _PlanCard(
              selected: !_yearly,
              title: 'Monthly',
              price: '₹499 / month',
              note: 'Cancel anytime',
              onTap: () => setState(() => _yearly = false),
            ),
            SizedBox(height: 12.h),
            _PlanCard(
              selected: _yearly,
              title: 'Yearly',
              price: '₹4,999 / year',
              note: '2 months free',
              onTap: () => setState(() => _yearly = true),
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_yearly ? 'Yearly Pro enabled locally (demo).' : 'Monthly Pro enabled locally (demo).')));
                Navigator.pop(context);
              },
              child: const Text('Subscribe'),
            ),
            SizedBox(height: 10.h),
            Text('No real payment is processed in Phase 1.', style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final bool selected;
  final String title;
  final String price;
  final String note;
  final VoidCallback onTap;
  const _PlanCard({required this.selected, required this.title, required this.price, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: selected ? theme.colorScheme.primary : null,
      child: InkWell(
        borderRadius: BorderRadius.circular(22.r),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(18.w),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(selected ? 'SELECTED' : 'PLAN', style: theme.textTheme.bodySmall?.copyWith(color: selected ? (theme.brightness == Brightness.dark ? const Color(0xCC130F26) : Colors.white70) : theme.colorScheme.primary, fontWeight: FontWeight.w800)),
            SizedBox(height: 6.h),
            Text(title, style: theme.textTheme.titleLarge?.copyWith(color: selected ? (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white) : null)),
            SizedBox(height: 4.h),
            Text(price, style: theme.textTheme.bodyLarge?.copyWith(color: selected ? (theme.brightness == Brightness.dark ? const Color(0xFF130F26) : Colors.white) : null, fontWeight: FontWeight.w700)),
            Text(note, style: theme.textTheme.bodySmall?.copyWith(color: selected ? (theme.brightness == Brightness.dark ? const Color(0xB3130F26) : Colors.white70) : null)),
          ]),
        ),
      ),
    );
  }
}
