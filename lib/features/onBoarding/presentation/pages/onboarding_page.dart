import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constant/app_constant.dart';
import '../../data/onboarding_data.dart';
import '../cubit/onboarding_cubit.dart';
import '../widgets/custom_dots_indicator.dart';
import '../widgets/onboarding_content.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNextPressed(OnBoardingCubit cubit) {
    final currentIndex = cubit.state.currentIndex;
    if (currentIndex < OnBoardingData.items.length - 1) {
      _pageController.animateToPage(
        currentIndex + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onBackPressed(OnBoardingCubit cubit) {
    final currentIndex = cubit.state.currentIndex;
    if (currentIndex > 0) {
      _pageController.animateToPage(
        currentIndex - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onSkipPressed() {
    // Navigate to splash (you can change this to login or home later)
    context.go(loginView);
  }

  void _onGetStartedPressed() {
    context.go(loginView);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    return BlocProvider(
      create: (context) => OnBoardingCubit(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
            builder: (context, state) {
              final cubit = context.read<OnBoardingCubit>();
              final isLastPage =
                  state.currentIndex == OnBoardingData.items.length - 1;
              final isFirstPage = state.currentIndex == 0;

              return Column(
                children: [
                  // Skip Button (top right)
                  if (!isLastPage)
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: TextButton(
                          onPressed: _onSkipPressed,
                          child: Text(
                            'Skip',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 56),

                  // PageView with onboarding content
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        cubit.updatePageIndex(index);
                      },
                      itemCount: OnBoardingData.items.length,
                      itemBuilder: (context, index) {
                        return OnBoardingContent(
                          item: OnBoardingData.items[index],
                        );
                      },
                    ),
                  ),

                  // Dots Indicator
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24.0),
                    child: CustomDotsIndicator(
                      dotsCount: OnBoardingData.items.length,
                      currentIndex: state.currentIndex,
                    ),
                  ),

                  // Navigation Buttons
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.08,
                      vertical: 24,
                    ),
                    child: Row(
                      children: [
                        // Back Button (only show if not first page)
                        if (!isFirstPage)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _onBackPressed(cubit),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                side: BorderSide(
                                  color: theme.colorScheme.primary,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                'Back',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          ),

                        if (!isFirstPage) const SizedBox(width: 16),

                        // Next / Get Started Button
                        Expanded(
                          flex: isFirstPage ? 1 : 1,
                          child: ElevatedButton(
                            onPressed: isLastPage
                                ? _onGetStartedPressed
                                : () => _onNextPressed(cubit),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isLastPage ? 'Get Started' : 'Next',
                                  style: theme.textTheme.labelLarge,
                                ),
                                if (!isLastPage) ...[
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.arrow_forward,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
