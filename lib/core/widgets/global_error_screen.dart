import 'package:flutter/material.dart';

/// ------------------------------------------------------------
/// Error Types (Logical classification)
/// ------------------------------------------------------------
enum AppErrorType { network, firebase, auth, permission, notFound, unknown }

/// ------------------------------------------------------------
/// UI Model for Error Screen
/// ------------------------------------------------------------
class AppErrorUI {
  final String title;
  final String message;
  final IconData icon;

  const AppErrorUI({
    required this.title,
    required this.message,
    required this.icon,
  });
}

/// ------------------------------------------------------------
/// Error Mapper
/// Converts FlutterErrorDetails -> UI-friendly error
/// ------------------------------------------------------------
AppErrorUI mapErrorToUI(FlutterErrorDetails details) {
  final exception = details.exception.toString();

  // 🌐 Network errors
  if (exception.contains('SocketException') ||
      exception.contains('Network') ||
      exception.contains('HttpException')) {
    return const AppErrorUI(
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again later.',
      icon: Icons.wifi_off_rounded,
    );
  }

  // ☁️ Firebase general
  if (exception.contains('FirebaseException')) {
    return const AppErrorUI(
      title: 'Service Unavailable',
      message: 'Our servers are currently unavailable. Please try again later.',
      icon: Icons.cloud_off_rounded,
    );
  }

  // 🔐 Firebase Auth
  if (exception.contains('FirebaseAuthException')) {
    return const AppErrorUI(
      title: 'Authentication Error',
      message: 'There was a problem with your account. Please try again later.',
      icon: Icons.lock_outline_rounded,
    );
  }

  // 🚫 Permissions
  if (exception.contains('Permission')) {
    return const AppErrorUI(
      title: 'Permission Denied',
      message: 'Required permissions are missing to continue.',
      icon: Icons.block_rounded,
    );
  }

  // 🔍 Not Found / 404
  if (exception.contains('404') || exception.contains('Not Found')) {
    return const AppErrorUI(
      title: 'Page Not Found',
      message: 'The requested resource could not be found.',
      icon: Icons.search_off_rounded,
    );
  }

  // ❓ Unknown fallback
  return const AppErrorUI(
    title: 'Oops! Something went wrong',
    message: 'An unexpected error occurred. We are working on it.',
    icon: Icons.sync_problem_outlined,
  );
}

/// ------------------------------------------------------------
/// Global Error Screen Widget (Material 3)
/// ------------------------------------------------------------
class GlobalErrorScreen extends StatelessWidget {
  final FlutterErrorDetails details;
  final VoidCallback onBackToHome;

  const GlobalErrorScreen({
    super.key,
    required this.details,
    required this.onBackToHome,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final errorUI = mapErrorToUI(details);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/errors/smart_error.png',
                  height: 150,
                  width: 150,
                ),

                const SizedBox(height: 32),

                // 📝 Title
                Text(
                  errorUI.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                // 🧾 Description
                Text(
                  errorUI.message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 2,
                  ),
                ),

                const SizedBox(height: 40),

                // 🔘 Back to Home
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.home_rounded, size: 20),
                    label: const Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onPressed: onBackToHome,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
