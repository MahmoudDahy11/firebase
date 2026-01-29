import 'package:flutter/material.dart';

class CreatePasswordController {
  // ValueNotifiers for state management
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<double> passwordStrength = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> obscurePassword = ValueNotifier<bool>(true);
  final ValueNotifier<bool> obscureConfirmPassword = ValueNotifier<bool>(true);

  // Text controllers
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Password validation requirements
  final ValueNotifier<bool> hasMinLength = ValueNotifier<bool>(false);
  final ValueNotifier<bool> hasUpperCase = ValueNotifier<bool>(false);
  final ValueNotifier<bool> hasLowerCase = ValueNotifier<bool>(false);
  final ValueNotifier<bool> hasNumber = ValueNotifier<bool>(false);
  final ValueNotifier<bool> hasSpecialChar = ValueNotifier<bool>(false);

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    // Update password requirements
    _updatePasswordRequirements(value);

    // Calculate password strength
    _calculatePasswordStrength(value);

    return null;
  }

  // Confirm password validation
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }

    if (value != passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  // Update password requirements
  void _updatePasswordRequirements(String password) {
    hasMinLength.value = password.length >= 8;
    hasUpperCase.value = RegExp(r'[A-Z]').hasMatch(password);
    hasLowerCase.value = RegExp(r'[a-z]').hasMatch(password);
    hasNumber.value = RegExp(r'[0-9]').hasMatch(password);
    hasSpecialChar.value = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
  }

  // Calculate password strength
  void _calculatePasswordStrength(String password) {
    double strength = 0.0;

    if (password.length >= 8) strength += 0.2;
    if (password.length >= 12) strength += 0.1;
    if (RegExp(r'[a-z]').hasMatch(password)) strength += 0.2;
    if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.2;
    if (RegExp(r'[0-9]').hasMatch(password)) strength += 0.15;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) strength += 0.15;

    passwordStrength.value = strength.clamp(0.0, 1.0);
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  // Get password strength color
  Color getPasswordStrengthColor() {
    if (passwordStrength.value < 0.3) {
      return Colors.red;
    } else if (passwordStrength.value < 0.6) {
      return Colors.orange;
    } else if (passwordStrength.value < 0.8) {
      return Colors.yellow;
    } else {
      return Colors.green;
    }
  }

  // Get password strength text
  String getPasswordStrengthText() {
    if (passwordStrength.value < 0.3) {
      return 'Weak';
    } else if (passwordStrength.value < 0.6) {
      return 'Fair';
    } else if (passwordStrength.value < 0.8) {
      return 'Good';
    } else {
      return 'Strong';
    }
  }

  // Create new password method (placeholder for future backend integration)
  Future<void> createNewPassword() async {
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

      // TODO: Implement actual password reset logic with Firebase/Backend

      // Reset loading state
      isLoading.value = false;

      // Navigate to login (will be implemented in the page)
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to create new password. Please try again.';
    }
  }

  // Dispose method to clean up resources
  void dispose() {
    isLoading.dispose();
    errorMessage.dispose();
    passwordStrength.dispose();
    obscurePassword.dispose();
    obscureConfirmPassword.dispose();
    hasMinLength.dispose();
    hasUpperCase.dispose();
    hasLowerCase.dispose();
    hasNumber.dispose();
    hasSpecialChar.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
