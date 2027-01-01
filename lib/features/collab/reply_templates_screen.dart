import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReplyTemplatesScreen extends StatelessWidget {
  const ReplyTemplatesScreen({super.key});

  static const _replies = [
    ('EN', '“Making this next — follow so you don’t miss it.”'),
    ('HI', '“Full recipe next reel pe aa raha hai 👀”'),
    ('Travel', '“Itinerary drop this Wednesday. Save this comment.”'),
    ('Fitness', '“Beginner routine kal aa raha hai — save kar lo!”'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Reply templates')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            Text('Quick replies that point commenters to the upcoming video.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            SizedBox(height: 16.h),
            for (final r in _replies) ...[
              Card(
                child: ListTile(
                  title: Text(r.$2, style: theme.textTheme.bodyLarge),
                  subtitle: Padding(padding: EdgeInsets.only(top: 8.h), child: Text(r.$1)),
                  trailing: IconButton(
                    icon: const Icon(Icons.copy),
                    onPressed: () async {
                      await Clipboard.setData(ClipboardData(text: r.$2));
                      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reply copied.')));
                    },
                  ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
            SizedBox(height: 8.h),
            OutlinedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Custom templates are saved locally in a future update.'))),
              icon: const Icon(Icons.add),
              label: const Text('Add custom'),
            ),
          ],
        ),
      ),
    );
  }
}
