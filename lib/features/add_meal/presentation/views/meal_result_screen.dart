import 'package:flutter/material.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/domain/repos/add_meal_repository.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_app_bar.dart';
import 'package:nutrivision/features/add_meal/presentation/widgets/meal_result_body.dart';

import '../models/meal_result_args.dart';


class MealResultScreen extends StatefulWidget {
  const MealResultScreen({this.args, super.key});

  final MealResultArgs? args;

  @override
  State<MealResultScreen> createState() => _MealResultScreenState();
}

class _MealResultScreenState extends State<MealResultScreen> {
  MealAnalysis? _analysis;
  AppFailure? _alternativeFailure;
  bool _isAnalyzingAlternative = false;

  @override
  void initState() {
    super.initState();
    _analysis = widget.args?.analysis;

    if (widget.args?.isAlternative ?? false) {
      _isAnalyzingAlternative = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _analyzeAlternative();
      });
    }
  }

  Future<void> _analyzeAlternative() async {
    final alternativeName = widget.args?.analysis.name.trim();
    if (alternativeName == null || alternativeName.isEmpty) {
      setState(() {
        _isAnalyzingAlternative = false;
        _alternativeFailure = const AppFailure(code: FailureCode.invalidInput);
      });
      return;
    }

    setState(() {
      _isAnalyzingAlternative = true;
      _alternativeFailure = null;
    });

    try {
      final result = await getIt<AddMealRepository>().analyzeMeal(
        description: alternativeName,
      );
      if (!mounted) return;

      result.when(
        onSuccess: (analysis) => setState(() {
          _analysis = analysis;
          _isAnalyzingAlternative = false;
          _alternativeFailure = null;
        }),
        onError: (failure) => setState(() {
          _isAnalyzingAlternative = false;
          _alternativeFailure = failure;
        }),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isAnalyzingAlternative = false;
        _alternativeFailure = const AppFailure(code: FailureCode.unknown);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;
    final isAlternative = args?.isAlternative ?? false;
    final analysis = _analysis;
    final imagePath = isAlternative ? null : args?.imagePath;
    final imageUrl = _resolveImageUrl(args, analysis, isAlternative);

    return Scaffold(
      appBar: MealResultAppBar(imagePath: imagePath),
      body: SafeArea(
        child: MealResultBody(
          analysis: analysis,
          alternativePreview: args?.analysis,
          args: args,
          imagePath: imagePath,
          imageUrl: imageUrl,
          isAlternative: isAlternative,
          isAnalyzingAlternative: _isAnalyzingAlternative,
          alternativeFailure: _alternativeFailure,
          onRetryAlternative: _analyzeAlternative,
        ),
      ),
    );
  }
}

String? _resolveImageUrl(
  MealResultArgs? args,
  MealAnalysis? analysis,
  bool isAlternative,
) {
  final argumentImageUrl = args?.imageUrl?.trim();
  final analysisImageUrl = analysis?.imageUrl.trim();

  if (isAlternative) {
    return argumentImageUrl?.isNotEmpty == true
        ? argumentImageUrl
        : analysisImageUrl;
  }
  return analysisImageUrl?.isNotEmpty == true
      ? analysisImageUrl
      : argumentImageUrl;
}
