import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController(text: 'tom@example.com');

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _continue() {
    // Local stub: no real auth in Phase 1.
    context.go('/today');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Welcome, Tom', style: theme.textTheme.displayLarge),
              SizedBox(height: 8.h),
              Text('Use your email or continue as a guest. Your data stays on this device.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              SizedBox(height: 24.h),
              Text('Email', style: theme.textTheme.bodySmall),
              SizedBox(height: 6.h),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(hintText: 'you@example.com'),
              ),
              const Spacer(),
              ElevatedButton(onPressed: _continue, child: const Text('Continue')),
              SizedBox(height: 10.h),
              OutlinedButton(onPressed: () => context.go('/today'), child: const Text('Continue as guest')),
              SizedBox(height: 8.h),
            ],
          ),
        ),
      ),
    );
  }
}
