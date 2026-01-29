import 'package:flutter/material.dart';

import '../../domain/entities/onboarding_item.dart';

/// OnBoarding Content Widget
///
/// Displays the content for a single onboarding screen including
/// image, title, and description.
class OnBoardingContent extends StatelessWidget {
  /// The onboarding item to display
  final OnBoardingItem item;

  const OnBoardingContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    // Responsive sizing
    final isSmallScreen = size.width < 360;
    final imageHeight = size.height * (isSmallScreen ? 0.35 : 0.40);
    final horizontalPadding = size.width * 0.08;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image
          Container(
            height: imageHeight,
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Image.asset(item.imagePath, fit: BoxFit.contain),
          ),

          SizedBox(height: size.height * 0.05),

          // Title
          Text(
            item.title,
            style: theme.textTheme.headlineLarge?.copyWith(
              fontSize: isSmallScreen ? 24 : 28,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: size.height * 0.02),

          // Description
          Text(
            item.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: isSmallScreen ? 13 : 14,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
