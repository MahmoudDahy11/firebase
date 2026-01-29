import 'package:flutter/material.dart';

class SignUpController {
  // ValueNotifiers for state management
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<bool> termsAccepted = ValueNotifier<bool>(false);
  final ValueNotifier<double> passwordStrength = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> obscurePassword = ValueNotifier<bool>(true);
  final ValueNotifier<bool> obscureConfirmPassword = ValueNotifier<bool>(true);

  // Text controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Name validation
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }

    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }

    return null;
  }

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

  // Phone validation
  String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    final phoneRegex = RegExp(r'^\+?[\d\s-]{10,}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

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

  // Toggle terms acceptance
  void toggleTermsAccepted() {
    termsAccepted.value = !termsAccepted.value;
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

  // Sign up method (placeholder for future backend integration)
  Future<void> signUp() async {
    // Clear previous error
    errorMessage.value = null;

    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Check if terms are accepted
    if (!termsAccepted.value) {
      errorMessage.value = 'Please accept the terms and conditions';
      return;
    }

    // Set loading state
    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // TODO: Implement actual sign up logic with Firebase/Backend
      // For now, just simulate success

      // Reset loading state
      isLoading.value = false;

      // Navigate to OTP verification (will be implemented in the page)
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Sign up failed. Please try again.';
    }
  }

  // Social sign up methods (placeholders)
  Future<void> signUpWithGoogle() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Google Sign Up
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Google sign up failed';
    }
  }

  Future<void> signUpWithFacebook() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Facebook Sign Up
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Facebook sign up failed';
    }
  }

  Future<void> signUpWithApple() async {
    isLoading.value = true;
    try {
      await Future.delayed(const Duration(seconds: 1));
      // TODO: Implement Apple Sign Up
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Apple sign up failed';
    }
  }

  // Dispose method to clean up resources
  void dispose() {
    isLoading.dispose();
    errorMessage.dispose();
    termsAccepted.dispose();
    passwordStrength.dispose();
    obscurePassword.dispose();
    obscureConfirmPassword.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
