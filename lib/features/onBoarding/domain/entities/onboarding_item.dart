/// OnBoarding Item Entity
///
/// Represents a single onboarding screen with its content.
class OnBoardingItem {
  /// The title displayed on the onboarding screen
  final String title;

  /// The description text displayed on the onboarding screen
  final String description;

  /// The asset path for the image displayed on the onboarding screen
  final String imagePath;

  const OnBoardingItem({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}
