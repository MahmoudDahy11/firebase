import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/google_cubit/google_cubit.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/login_cubit/login_cubit.dart';

import '../../../../core/constant/app_constant.dart';
import '../../../../core/helper/show_snak_bar.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

import 'widgets/auth_footer.dart';
import 'widgets/auth_header.dart';
import 'widgets/social_login_buttons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ValueNotifier<bool> _rememberMe = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _rememberMe.dispose();
    _isPasswordVisible.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Please enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            BlocListener<LoginCubit, LoginState>(
              listener: (context, state) {
                if (state is LoginSuccess) {
                  context.go(homeRoot);

                  showSnakBar(context, 'Login successful!');
                } else if (state is LoginFailure) {
                  showSnakBar(context, state.errMessage, isError: true);
                  log('Login Failure: ${state.errMessage}');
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
                  log('Google Login Failure: ${state.errMessage}');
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
                      title: 'Welcome Back!',
                      subtitle: 'Sign in to continue shopping',
                      showBackButton: false,
                    ),
                    const SizedBox(height: 32),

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

                    // Password Field
                    AppTextField(
                      label: 'Password',
                      hint: 'Enter your password',
                      controller: _passwordController,
                      isPassword: true,
                      prefixIcon: Icons.lock_outline,
                      validator: _validatePassword,
                    ),
                    const SizedBox(height: 16),

                    // Remember Me & Forgot Password
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: _rememberMe,
                          builder: (context, rememberMe, _) {
                            return Row(
                              children: [
                                Checkbox(
                                  value: rememberMe,
                                  onChanged: (value) =>
                                      _rememberMe.value = value ?? false,
                                ),
                                Text(
                                  'Remember me',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            );
                          },
                        ),
                        TextButton(
                          onPressed: () => context.push(forgetPasswordView),
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Login Button
                    BlocBuilder<LoginCubit, LoginState>(
                      builder: (context, state) {
                        return AppButton(
                          text: 'Login',
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context
                                  .read<LoginCubit>()
                                  .signInWithEmailAndPassword(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text,
                                  );
                            }
                          },
                          isLoading: state is LoginLoading,
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Social Login
                    BlocBuilder<GoogleCubit, GoogleState>(
                      builder: (context, state) {
                        return SocialLoginButtons(
                          onGooglePressed: () {
                            context.read<GoogleCubit>().signInWithGoogle();
                          },
                          // TODO: Implement Facebook/Apple cubits or leave as placeholders
                          isLoading: state is GoogleLoading,
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Sign Up Link
                    AuthFooter(
                      question: "Don't have an account?",
                      actionText: 'Sign Up',
                      onActionPressed: () => context.push(signupView),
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
