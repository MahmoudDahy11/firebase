import 'package:flutter/material.dart';

class ForgotPasswordController {
  // ValueNotifiers for state management
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<bool> otpSent = ValueNotifier<bool>(false);

  // Text controllers
  final TextEditingController emailController = TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Send OTP method (placeholder for future backend integration)
  Future<void> sendOTP() async {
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

      // TODO: Implement actual send OTP logic with Firebase/Backend
      // For now, just simulate success

      // Set OTP sent state
      otpSent.value = true;

      // Reset loading state
      isLoading.value = false;

      // Navigate to OTP verification (will be implemented in the page)
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to send OTP. Please try again.';
    }
  }

  // Dispose method to clean up resources
  void dispose() {
    isLoading.dispose();
    errorMessage.dispose();
    otpSent.dispose();
    emailController.dispose();
  }
}
