import 'package:flutter/material.dart';

class LoginController {
  // ValueNotifiers for state management
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<bool> rememberMe = ValueNotifier<bool>(false);
  final ValueNotifier<bool> obscurePassword = ValueNotifier<bool>(true);

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    // Check if it's a valid email format
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  // Toggle remember me
  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  // Login method (placeholder for future backend integration)
  Future<void> login() async {
    // Clear previous error
    errorMessage.value = null;

    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Set loading state
    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // TODO: Implement actual login logic with Firebase/Backend
      // For now, just simulate success

      // Reset loading state
      isLoading.value = false;

      // Navigate to home (will be implemented in the page)
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Login failed. Please try again.';
    }
  }

  // Social login methods (placeholders)
  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Google Sign In
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Google sign in failed';
    }
  }

  Future<void> loginWithFacebook() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Facebook Sign In
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Facebook sign in failed';
    }
  }

  Future<void> loginWithApple() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Apple Sign In
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Apple sign in failed';
    }
  }

  // Dispose method to clean up resources
  void dispose() {
    isLoading.dispose();
    errorMessage.dispose();
    rememberMe.dispose();
    obscurePassword.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
