import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constant/app_constant.dart';
import '../../../../core/widgets/custom_button.dart';
import 'controllers/otp_controller.dart';
import 'widgets/auth_header.dart';

class OTPVerificationPage extends StatefulWidget {
  final String? email;
  final String type; // 'signup' or 'reset'

  const OTPVerificationPage({super.key, this.email, required this.type});

  @override
  State<OTPVerificationPage> createState() => _OTPVerificationPageState();
}

class _OTPVerificationPageState extends State<OTPVerificationPage> {
  late final OTPController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OTPController(
      otpType: widget.type,
      emailOrPhone: widget.email,
    );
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthHeader(
                  title: 'Verify OTP',
                  subtitle: 'Enter the 6-digit code sent to your email',
                  showBackButton: true,
                ),
                const SizedBox(height: 16),

                // Email Display
                if (widget.email != null)
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.email!,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Icon(
                            Icons.edit,
                            size: 18,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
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

                // OTP Input Fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    6,
                    (index) => _OTPField(
                      controller: _controller.otpControllers[index],
                      focusNode: _controller.focusNodes[index],
                      onChanged: (value) =>
                          _controller.onOTPChanged(index, value),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Timer and Resend
                ValueListenableBuilder<bool>(
                  valueListenable: _controller.canResend,
                  builder: (context, canResend, _) {
                    return ValueListenableBuilder<int>(
                      valueListenable: _controller.remainingSeconds,
                      builder: (context, remainingSeconds, _) {
                        return Center(
                          child: canResend
                              ? TextButton(
                                  onPressed: _controller.resendOTP,
                                  child: Text(
                                    'Resend OTP',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              : Text(
                                  'Resend OTP in ${_controller.getFormattedTime()}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Verify Button
                ValueListenableBuilder<bool>(
                  valueListenable: _controller.isLoading,
                  builder: (context, isLoading, _) {
                    return AppButton(
                      text: 'Verify',
                      onPressed: () async {
                        await _controller.verifyOTP();
                        if (!mounted) return;
                        if (_controller.errorMessage.value == null) {
                          final router = GoRouter.of(context);
                          if (widget.type == 'signup') {
                            router.go(loginView);
                          } else {
                            router.push(createNewPasswordView);
                          }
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
    );
  }
}

class _OTPField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final Function(String) onChanged;

  const _OTPField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 60,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: Theme.of(context).textTheme.headlineMedium,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.2),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 2,
            ),
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }
}
