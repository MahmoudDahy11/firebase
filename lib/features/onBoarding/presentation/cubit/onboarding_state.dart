part of 'onboarding_cubit.dart';

/// OnBoarding State
///
/// Represents the current state of the onboarding flow.
class OnBoardingState {
  /// The current page index (0-based)
  final int currentIndex;

  const OnBoardingState({this.currentIndex = 0});

  /// Creates a copy of this state with the given fields replaced
  OnBoardingState copyWith({int? currentIndex}) {
    return OnBoardingState(currentIndex: currentIndex ?? this.currentIndex);
  }
}
