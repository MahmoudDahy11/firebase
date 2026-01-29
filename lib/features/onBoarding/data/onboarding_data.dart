import '../domain/entities/onboarding_item.dart';

/// OnBoarding Data Source
///
/// Provides static onboarding data for the application.
class OnBoardingData {
  /// List of onboarding items to display
  static const List<OnBoardingItem> items = [
    OnBoardingItem(
      title: 'Discover Trends',
      description:
          'Explore the latest styles in fashion and next-gen electronics. Curated collections just for you.',
      imagePath: 'assets/images/onboarding/onboarding_trends.png',
    ),
    OnBoardingItem(
      title: 'Secure Checkout',
      description:
          'Experience worry-free shopping. We support all major credit cards, Apple Pay, and offer Cash on Delivery.',
      imagePath: 'assets/images/onboarding/onboarding_secure.png',
    ),
    OnBoardingItem(
      title: 'Fast Delivery',
      description:
          'We understand you can\'t wait. Enjoy same-day delivery on select items and real-time tracking from our store to your door.',
      imagePath: 'assets/images/onboarding/onboarding_delivery.png',
    ),
  ];
}
