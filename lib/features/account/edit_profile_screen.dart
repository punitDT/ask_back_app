import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _name = TextEditingController(text: 'Tom');
  final _handle = TextEditingController(text: 'tom.creates');
  final _focus = TextEditingController(text: 'Food, travel, fitness');

  @override
  void dispose() {
    _name.dispose();
    _handle.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit profile')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20.w),
          children: [
            _label('Name'),
            TextField(controller: _name),
            SizedBox(height: 16.h),
            _label('Handle'),
            TextField(controller: _handle),
            SizedBox(height: 16.h),
            _label('Creator focus'),
            TextField(controller: _focus, maxLines: 2),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved locally (demo).')));
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: EdgeInsets.only(bottom: 6.h),
    child: Text(text, style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.onSurfaceVariant)),
  );
}
