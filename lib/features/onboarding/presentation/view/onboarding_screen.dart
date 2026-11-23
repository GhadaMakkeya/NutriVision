import 'package:flutter/material.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/onboarding/data/model/onboarding_model.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_action_button.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_header.dart';
import 'package:nutrivision/features/onboarding/presentation/widgets/onboarding_slide.dart';
import 'package:nutrivision/generated/l10n.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({required this.onComplete, super.key});

  final Future<void> Function() onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();
  int currentPage = 0;
  bool isCompleting = false;

  bool get isLastPage => currentPage == OnboardingModel.pageCount - 1;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void goToNextPage() {
    if (isLastPage) {
      completeOnboarding();
      return;
    }

    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void skipOnboarding() {
    completeOnboarding();
  }

  Future<void> completeOnboarding() async {
    if (isCompleting) return;
    isCompleting = true;
    await widget.onComplete();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final pages = [
      OnboardingModel(
        title: strings.onboardingOneTitle,
        description: strings.onboardingOneDescription,
        imageAsset: OnboardingModel.images[0],
      ),
      OnboardingModel(
        title: strings.onboardingTwoTitle,
        description: strings.onboardingTwoDescription,
        imageAsset: OnboardingModel.images[1],
      ),
      OnboardingModel(
        title: strings.onboardingThreeTitle,
        description: strings.onboardingThreeDescription,
        imageAsset: OnboardingModel.images[2],
      ),
    ];
    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          children: [
            OnboardingHeader(onSkip: skipOnboarding),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: (page) => setState(() => currentPage = page),
                itemBuilder: (context, index) => OnboardingSlide(
                  model: pages[index],
                  currentPage: currentPage,
                ),
              ),
            ),
            OnboardingActionButton(
              label: isLastPage ? strings.getStarted : strings.next,
              onPressed: goToNextPage,
            ),
          ],
        ),
      ),
    );
  }
}
