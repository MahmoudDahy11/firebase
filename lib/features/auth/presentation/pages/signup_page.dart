import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_ecommerce/core/helper/show_snak_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/google_cubit/google_cubit.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/signup_cubit/signup_cubit.dart';

import '../../../../core/constant/app_constant.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

import 'widgets/auth_footer.dart';
import 'widgets/auth_header.dart';
import 'widgets/social_login_buttons.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ValueNotifier<bool> _termsAccepted = ValueNotifier<bool>(false);
  final ValueNotifier<double> _passwordStrength = ValueNotifier<double>(0.0);
  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _isConfirmPasswordVisible = ValueNotifier<bool>(
    true,
  );

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _termsAccepted.dispose();
    _passwordStrength.dispose();
    _isPasswordVisible.dispose();
    _isConfirmPasswordVisible.dispose();
    super.dispose();
  }

  // Validators
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) return 'Name is required';
    if (value.length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Please enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    _calculatePasswordStrength(value);
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  void _calculatePasswordStrength(String password) {
    double strength = 0.0;
    if (password.length >= 8) strength += 0.2;
    if (password.length >= 12) strength += 0.1;
    if (RegExp(r'[a-z]').hasMatch(password)) strength += 0.2;
    if (RegExp(r'[A-Z]').hasMatch(password)) strength += 0.2;
    if (RegExp(r'[0-9]').hasMatch(password)) strength += 0.15;
    if (RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password)) strength += 0.15;

    // Defer the update to avoid setState during build if called from validator
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _passwordStrength.value = strength.clamp(0.0, 1.0);
    });
  }

  Color _getPasswordStrengthColor(double strength) {
    if (strength < 0.3) return Colors.red;
    if (strength < 0.6) return Colors.orange;
    if (strength < 0.8) return Colors.yellow;
    return Colors.green;
  }

  String _getPasswordStrengthText(double strength) {
    if (strength < 0.3) return 'Weak';
    if (strength < 0.6) return 'Fair';
    if (strength < 0.8) return 'Good';
    return 'Strong';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            BlocListener<SignupCubit, SignupState>(
              listener: (context, state) {
                if (state is SignupSuccess) {
                  showSnakBar(context, 'Account created successfully!');
                  context.go(loginView);
                } else if (state is SignupFailure) {
                  showSnakBar(context, state.errMessage, isError: true);
                }
              },
            ),
            BlocListener<GoogleCubit, GoogleState>(
              listener: (context, state) {
                if (state is GoogleSuccess) {
                  context.go(homeRoot);
                  showSnakBar(context, 'Login with Google successful!');
                } else if (state is GoogleFailure) {
                  showSnakBar(context, state.errMessage, isError: true);
                }
              },
            ),
          ],
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(defaultPadding),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AuthHeader(
                      title: 'Create Account',
                      subtitle: 'Sign up to get started',
                      showBackButton: true,
                    ),
                    const SizedBox(height: 32),

                    // Full Name Field
                    AppTextField(
                      label: 'Full Name',
                      hint: 'Enter your full name',
                      controller: _nameController,
                      prefixIcon: Icons.person_outline,
                      validator: _validateName,
                    ),
                    const SizedBox(height: 16),

                    // Email Field
                    AppTextField(
                      label: 'Email',
                      hint: 'Enter your email',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: Icons.email_outlined,
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 16),

                    // Phone Field

                    // Password Field
                    AppTextField(
                      label: 'Password',
                      hint: 'Enter your password',
                      controller: _passwordController,
                      isPassword: true,
                      prefixIcon: Icons.lock_outline,
                      validator: _validatePassword,
                      onChanged: (value) => _calculatePasswordStrength(value),
                    ),
                    const SizedBox(height: 8),

                    // Password Strength Indicator
                    ValueListenableBuilder<double>(
                      valueListenable: _passwordStrength,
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
                                      _getPasswordStrengthColor(strength),
                                    ),
                                    minHeight: 6,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  _getPasswordStrengthText(strength),
                                  style: TextStyle(
                                    color: _getPasswordStrengthColor(strength),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 8),

                    // Confirm Password Field
                    AppTextField(
                      label: 'Confirm Password',
                      hint: 'Re-enter your password',
                      controller: _confirmPasswordController,
                      isPassword: true,
                      prefixIcon: Icons.lock_outline,
                      validator: _validateConfirmPassword,
                    ),
                    const SizedBox(height: 16),

                    // Terms & Conditions
                    ValueListenableBuilder<bool>(
                      valueListenable: _termsAccepted,
                      builder: (context, termsAccepted, _) {
                        return Row(
                          children: [
                            Checkbox(
                              value: termsAccepted,
                              onChanged: (val) =>
                                  _termsAccepted.value = val ?? false,
                            ),
                            Expanded(
                              child: Wrap(
                                children: [
                                  Text(
                                    'I agree to the ',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // TODO: Show terms and conditions
                                    },
                                    child: Text(
                                      'Terms & Conditions',
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Sign Up Button
                    BlocBuilder<SignupCubit, SignupState>(
                      builder: (context, state) {
                        return AppButton(
                          text: 'Sign Up',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (!_termsAccepted.value) {
                                showSnakBar(
                                  context,
                                  'Please accept terms and conditions',
                                  isError: true,
                                );
                                return;
                              }
                              context
                                  .read<SignupCubit>()
                                  .createUserWithEmailAndPassword(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text,
                                    name: _nameController.text.trim(),
                                  );
                            }
                          },
                          isLoading: state is SignupLoading,
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Social Sign Up
                    BlocBuilder<GoogleCubit, GoogleState>(
                      builder: (context, state) {
                        return SocialLoginButtons(
                          onGooglePressed: () {
                            context.read<GoogleCubit>().signInWithGoogle();
                          },

                          isLoading: state is GoogleLoading,
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Login Link
                    AuthFooter(
                      question: 'Already have an account?',
                      actionText: 'Login',
                      onActionPressed: () => context.pop(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
