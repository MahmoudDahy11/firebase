import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_ecommerce/core/di/get_it.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/forget_password_cubit/forget_password_cubit.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/otp_cubit/otp_cubit.dart';
import 'package:full_ecommerce/features/auth/presentation/cubits/signup_cubit/signup_cubit.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubits/google_cubit/google_cubit.dart';
import '../../features/auth/presentation/cubits/login_cubit/login_cubit.dart';
import '../../features/splash/splash.dart';
import '../../features/onBoarding/onboarding.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/otp_verification_page.dart';
import '../../features/auth/presentation/pages/create_new_password_page.dart';
import '../constant/app_constant.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const Splash(),
      ),
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnBoardingPage(),
      ),
      GoRoute(
        path: loginView,
        name: 'login',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<LoginCubit>()),
            BlocProvider(create: (context) => getIt<GoogleCubit>()),
          ],
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: signupView,
        name: 'signup',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<SignupCubit>()),
            BlocProvider(create: (context) => getIt<GoogleCubit>()),
          ],
          child: const SignUpPage(),
        ),
      ),
      GoRoute(
        path: forgetPasswordView,
        name: 'forgotPassword',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<ForgetPasswordCubit>(),
          child: const ForgotPasswordPage(),
        ),
      ),
      GoRoute(
        path: otpSignupView,
        name: 'otpSignup',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return BlocProvider(
            create: (context) => getIt<OtpCubit>(),
            child: OTPVerificationPage(email: extra?['email'], type: 'signup'),
          );
        },
      ),
      GoRoute(
        path: otpResetPasswordView,
        name: 'otpResetPassword',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return BlocProvider(
            create: (context) => getIt<OtpCubit>(),
            child: OTPVerificationPage(email: extra?['email'], type: 'reset'),
          );
        },
      ),
      GoRoute(
        path: createNewPasswordView,
        name: 'createNewPassword',
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<ForgetPasswordCubit>(),
          child: const CreateNewPasswordPage(),
        ),
      ),
    ],
    // errorBuilder: (context, state) =>
    //     const Scaffold(body: Center(child: Text('Page Not Found'))),
  );
}
