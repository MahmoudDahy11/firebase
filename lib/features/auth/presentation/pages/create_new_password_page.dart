import 'package:flutter/material.dart';
import 'package:full_ecommerce/core/helper/show_snak_bar.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constant/app_constant.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import 'controllers/create_password_controller.dart';
import 'widgets/auth_header.dart';

class CreateNewPasswordPage extends StatefulWidget {
  const CreateNewPasswordPage({super.key});

  @override
  State<CreateNewPasswordPage> createState() => _CreateNewPasswordPageState();
}

class _CreateNewPasswordPageState extends State<CreateNewPasswordPage> {
  late final CreatePasswordController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CreatePasswordController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(defaultPadding),
            child: Form(
              key: _controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AuthHeader(
                    title: 'Create New Password',
                    subtitle:
                        'Your new password must be different from previous passwords',
                    showBackButton: true,
                  ),
                  const SizedBox(height: 32),

                  // Error Message
                  ValueListenableBuilder<String?>(
                    valueListenable: _controller.errorMessage,
                    builder: (context, error, _) {
                      if (error == null) return const SizedBox.shrink();
                      return Container(
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Theme.of(context).colorScheme.error,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                error,
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  // New Password Field
                  AppTextField(
                    label: 'New Password',
                    hint: 'Enter your new password',
                    controller: _controller.passwordController,
                    isPassword: true,
                    prefixIcon: Icons.lock_outline,
                    validator: _controller.validatePassword,
                  ),
                  const SizedBox(height: 8),

                  // Password Strength Indicator
                  ValueListenableBuilder<double>(
                    valueListenable: _controller.passwordStrength,
                    builder: (context, strength, _) {
                      if (strength == 0) return const SizedBox.shrink();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: LinearProgressIndicator(
                                  value: strength,
                                  backgroundColor: Colors.grey[300],
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _controller.getPasswordStrengthColor(),
                                  ),
                                  minHeight: 6,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                _controller.getPasswordStrengthText(),
                                style: TextStyle(
                                  color: _controller.getPasswordStrengthColor(),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                        ],
                      );
                    },
                  ),

                  // Password Requirements
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Password must contain:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        _PasswordRequirement(
                          text: 'At least 8 characters',
                          isMetNotifier: _controller.hasMinLength,
                        ),
                        _PasswordRequirement(
                          text: 'At least one uppercase letter',
                          isMetNotifier: _controller.hasUpperCase,
                        ),
                        _PasswordRequirement(
                          text: 'At least one lowercase letter',
                          isMetNotifier: _controller.hasLowerCase,
                        ),
                        _PasswordRequirement(
                          text: 'At least one number',
                          isMetNotifier: _controller.hasNumber,
                        ),
                        _PasswordRequirement(
                          text: 'At least one special character',
                          isMetNotifier: _controller.hasSpecialChar,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Confirm Password Field
                  AppTextField(
                    label: 'Confirm Password',
                    hint: 'Re-enter your new password',
                    controller: _controller.confirmPasswordController,
                    isPassword: true,
                    prefixIcon: Icons.lock_outline,
                    validator: _controller.validateConfirmPassword,
                  ),
                  const SizedBox(height: 24),

                  // Create Password Button
                  ValueListenableBuilder<bool>(
                    valueListenable: _controller.isLoading,
                    builder: (context, isLoading, _) {
                      return AppButton(
                        text: 'Reset Password',
                        onPressed: () async {
                          await _controller.createNewPassword();
                          if (!mounted) return;
                          if (_controller.errorMessage.value == null) {
                            final router = GoRouter.of(context);
                            showSnakBar(
                              context,
                              'Password reset successfully!',
                            );
                            router.go(loginView);
                          }
                        },
                        isLoading: isLoading,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PasswordRequirement extends StatelessWidget {
  final String text;
  final ValueNotifier<bool> isMetNotifier;

  const _PasswordRequirement({required this.text, required this.isMetNotifier});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isMetNotifier,
      builder: (context, isMet, _) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Icon(
                isMet ? Icons.check_circle : Icons.radio_button_unchecked,
                size: 18,
                color: isMet ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isMet ? Colors.green : Colors.grey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
