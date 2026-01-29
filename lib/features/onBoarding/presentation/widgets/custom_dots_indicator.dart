import 'package:flutter/material.dart';

/// Custom Dots Indicator
///
/// Displays page indicators (dots) with animation for the onboarding flow.
class CustomDotsIndicator extends StatelessWidget {
  /// Total number of dots to display
  final int dotsCount;

  /// The index of the currently active dot
  final int currentIndex;

  /// The color of the active dot
  final Color? activeColor;

  /// The color of inactive dots
  final Color? inactiveColor;

  const CustomDotsIndicator({
    super.key,
    required this.dotsCount,
    required this.currentIndex,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeDotColor = activeColor ?? theme.colorScheme.primary;
    final inactiveDotColor =
        inactiveColor ?? theme.colorScheme.secondary.withValues(alpha: 0.3);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        dotsCount,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: currentIndex == index ? 24 : 8,
          decoration: BoxDecoration(
            color: currentIndex == index ? activeDotColor : inactiveDotColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
