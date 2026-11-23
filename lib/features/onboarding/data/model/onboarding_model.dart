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

  static const pageCount = 3;
  static const images = <String>[
    AppAssets.imagesOnboardingOne,
    AppAssets.imagesOnboardingTwo,
    AppAssets.imagesOnboardingThree,
  ];
}
