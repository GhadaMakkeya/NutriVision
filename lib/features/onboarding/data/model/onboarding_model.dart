import 'package:nutrivision/core/constants/app_assets.dart';

class OnboardingModel {
  const OnboardingModel({
    required this.title,
    required this.description,
    required this.imageAsset,
  });

  final String title;
  final String description;
  final String imageAsset;

  static const pages = <OnboardingModel>[
    OnboardingModel(
      title: 'AI-Powered\nNutrition Insights',
      description:
          'Simply describe your meal, and get instant analysis, plus healthy alternatives.',
      imageAsset: AppAssets.imagesOnboardingOne,
    ),
    OnboardingModel(
      title: 'Healthy Choices,\nMade Easy',
      description:
          'Discover new recipes, explore healthy alternatives and build better habits.',
      imageAsset: AppAssets.imagesOnboardingTwo,
    ),
    OnboardingModel(
      title: 'Build Healthy Habits',
      description:
          'Track your nutrition and make simple choices that support your goals.',
      imageAsset: AppAssets.imagesOnboardingThree,
    ),
  ];
}
