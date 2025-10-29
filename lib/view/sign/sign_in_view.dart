// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/auth_viewmodel.dart';

class SignInView extends StatelessWidget {
  static const routeName = '/sign-in';
  const SignInView({super.key});

  void _simulateGoogleSignIn(BuildContext context) async {
    // Frontend-only: simulate Google sign-in, register device and navigate
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final auth = Provider.of<AuthViewModel>(context, listen: false);
      final ok = await auth.signInAndRegister(context);
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Device registration failed — continuing in demo mode',
            ),
          ),
        );
      }
    } finally {
      context.pop(); // remove loading dialog
    }

    // Continue to home
    // Navigator.of(context).pushReplacementNamed(HomeView.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 16),
            // MT Logo
            Image.asset(
              'assets/images/logo_mt.png',
              width: 180,
              height: 180,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),
            Text('Welcome to MyTravaly', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(
              'Sign in with Google to continue (frontend-only).',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.login),
                label: const Text('Sign in with Google'),
                onPressed: () => _simulateGoogleSignIn(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () async {
                final auth = Provider.of<AuthViewModel>(context, listen: false);
                await auth.signInAndRegister(context);
              },
              child: const Text('Skip (continue without sign-in)'),
            ),
          ],
        ),
      ),
    );
  }
}
