import 'package:flutter_bloc/flutter_bloc.dart';

part 'onboarding_state.dart';

/// OnBoarding Cubit
///
/// Manages the state of the onboarding flow including current page index.
class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(const OnBoardingState());

  /// Updates the current page index
  void updatePageIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  /// Moves to the next page
  void nextPage() {
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }

  /// Moves to the previous page
  void previousPage() {
    if (state.currentIndex > 0) {
      emit(state.copyWith(currentIndex: state.currentIndex - 1));
    }
  }

  /// Resets to the first page
  void reset() {
    emit(const OnBoardingState());
  }
}
