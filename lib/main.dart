import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:full_ecommerce/core/theme/app_theme.dart';
import 'package:full_ecommerce/core/widgets/global_error_screen.dart';

import 'core/di/get_it.dart';
import 'core/routes/app_routes.dart';
import 'features/auth/data/service/local_storage.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await LocalStorageService.init();
  await getItSetup();
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return GlobalErrorScreen(onBackToHome: () {}, details: details);
  };
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      showPerformanceOverlay: false,
      theme: AppTheme.lightTheme,
      routerConfig: AppRoutes.router,
      debugShowCheckedModeBanner: false,
    );
  }
}
