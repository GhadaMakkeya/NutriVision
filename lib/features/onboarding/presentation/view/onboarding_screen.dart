import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/onboarding/data/model/onboarding_model.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_action_button.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_header.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_slide.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onComplete});

  final VoidCallback? onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPage = 0;

  bool get isLastPage => currentPage == OnboardingModel.pages.length - 1;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void goToNextPage() {
    if (isLastPage) {
      widget.onComplete?.call();
      return;
    }

    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void skipOnboarding() {
    final onComplete = widget.onComplete;
    if (onComplete != null) {
      onComplete();
      return;
    }

    if (!isLastPage) {
      pageController.animateToPage(
        OnboardingModel.pages.length - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingHeader(onSkip: skipOnboarding),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: OnboardingModel.pages.length,
                onPageChanged: (page) => setState(() => currentPage = page),
                itemBuilder: (context, index) => OnboardingSlide(
                  model: OnboardingModel.pages[index],
                  currentPage: currentPage,
                ),
              ),
            ),
            OnboardingActionButton(
              label: isLastPage ? 'Get Started' : 'Next',
              onPressed: goToNextPage,
            ),
          ],
        ),
      ),
    );
  }
}
