import 'dart:async';
import 'package:flutter/material.dart';

class OTPController {
  // ValueNotifiers for state management
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> errorMessage = ValueNotifier<String?>(null);
  final ValueNotifier<int> remainingSeconds = ValueNotifier<int>(60);
  final ValueNotifier<bool> canResend = ValueNotifier<bool>(false);

  // Text controllers for 6 OTP fields
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  // Focus nodes for OTP fields
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  // Timer
  Timer? _timer;

  // Email/Phone for display
  String? emailOrPhone;

  // OTP Type (signup or reset password)
  String otpType;

  OTPController({required this.otpType, this.emailOrPhone}) {
    startTimer();
  }

  // Start countdown timer
  void startTimer() {
    remainingSeconds.value = 60;
    canResend.value = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        canResend.value = true;
        timer.cancel();
      }
    });
  }

  // Get OTP code
  String getOTPCode() {
    return otpControllers.map((controller) => controller.text).join();
  }

  // Validate OTP
  bool validateOTP() {
    final otp = getOTPCode();
    return otp.length == 6 && RegExp(r'^\d{6}$').hasMatch(otp);
  }

  // Handle OTP input change
  void onOTPChanged(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      // Move to next field
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      // Move to previous field on backspace
      focusNodes[index - 1].requestFocus();
    }

    // Auto-verify when all fields are filled
    if (index == 5 && value.isNotEmpty) {
      if (validateOTP()) {
        verifyOTP();
      }
    }
  }

  // Verify OTP method (placeholder for future backend integration)
  Future<void> verifyOTP() async {
    // Clear previous error
    errorMessage.value = null;

    // Validate OTP
    if (!validateOTP()) {
      errorMessage.value = 'Please enter a valid 6-digit OTP';
      return;
    }

    // Set loading state
    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // TODO: Implement actual OTP verification logic with Firebase/Backend
      // final otp = getOTPCode();

      // For demo purposes, accept any 6-digit code
      // In production, verify with backend

      // Reset loading state
      isLoading.value = false;

      // Navigate based on OTP type (will be implemented in the page)
      // If signup -> navigate to login
      // If reset password -> navigate to create new password
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Invalid OTP. Please try again.';
    }
  }

  // Resend OTP method (placeholder for future backend integration)
  Future<void> resendOTP() async {
    if (!canResend.value) {
      return;
    }

    // Clear previous error
    errorMessage.value = null;

    // Set loading state
    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // TODO: Implement actual resend OTP logic with Firebase/Backend

      // Reset loading state
      isLoading.value = false;

      // Restart timer
      startTimer();

      // Clear OTP fields
      for (var controller in otpControllers) {
        controller.clear();
      }

      // Focus first field
      focusNodes[0].requestFocus();
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to resend OTP. Please try again.';
    }
  }

  // Format remaining time
  String getFormattedTime() {
    final minutes = remainingSeconds.value ~/ 60;
    final seconds = remainingSeconds.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Dispose method to clean up resources
  void dispose() {
    _timer?.cancel();
    isLoading.dispose();
    errorMessage.dispose();
    remainingSeconds.dispose();
    canResend.dispose();

    for (var controller in otpControllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }
  }
}
