import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:career_path_planner/providers/auth_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return Scaffold(
      body: Center(
        child: authState.when(
          data: (user) {
            if (user != null) {
              return const CircularProgressIndicator();
            }
            return _buildLoginButton(ref);
          },
          loading: () => const CircularProgressIndicator(),
          error: (error, stack) => _buildErrorWidget(error),
        ),
      ),
    );
  }

  Widget _buildLoginButton(WidgetRef ref) {
    return ElevatedButton(
      onPressed: () async {
        await ref.read(authProvider.notifier).signInWithGoogle();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.login),
          SizedBox(width: 12),
          Text('Sign in with Google'),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(Object error) {
    return Center(
      child: Text('Error: $error'),
    );
  }
}