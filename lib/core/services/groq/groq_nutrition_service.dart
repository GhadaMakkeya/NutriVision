import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../common/models/meal_analysis_result.dart';
import '../../config/groq_config.dart';
import '../../error/app_failure.dart';
import '../../error/app_result.dart';
import '../../error/failure_code.dart';
import 'groq_client.dart';

class GroqNutritionService {
  GroqNutritionService(this._client);

  final GroqClient _client;

  /// Groq caps base64 image payloads at ~4 MB; base64 adds ~33%.
  static const int _maxImageBytes = 3 * 1024 * 1024;

  static const String _prompt = '''
Analyze the meal in the image and estimate its nutrition for the visible portion.
Return only a valid JSON object, with no markdown or extra text, using exactly
these fields: meal_name (string), calories (number, kcal), protein_g (number),
carbohydrates_g (number), fats_g (number), fiber_g (number), sugar_g (number),
sodium_mg (number), nutritional_advice (string). Give realistic estimates and
brief, practical nutritional advice. If the image is unclear, say so in the advice.
''';

  Future<AppResult<MealAnalysisResult>> analyzeMeal(
    Uint8List imageBytes, {
    String mimeType = 'image/jpeg',
    CancelToken? cancelToken,
  }) async {
    if (imageBytes.isEmpty) {
      return const Err(AppFailure(code: FailureCode.invalidInput));
    }
    if (imageBytes.lengthInBytes > _maxImageBytes) {
      return const Err(AppFailure(code: FailureCode.payloadTooLarge));
    }

    final imageDataUrl = 'data:$mimeType;base64,${base64Encode(imageBytes)}';

    final result = await _client.createChatCompletion(
      model: GroqConfig.visionModel,
      temperature: 0.2,
      cancelToken: cancelToken,
      messages: [
        {
          'role': 'user',
          'content': [
            {'type': 'text', 'text': _prompt},
            {
              'type': 'image_url',
              'image_url': {'url': imageDataUrl},
            },
          ],
        },
      ],
    );

    return switch (result) {
      Success<String>(:final data) => _parseMeal(data),
      Err<String>(:final failure) => Err(failure),
    };
  }

  AppResult<MealAnalysisResult> _parseMeal(String content) {
    try {
      final start = content.indexOf('{');
      final end = content.lastIndexOf('}');
      if (start < 0 || end < start) {
        throw const FormatException('No JSON object in model output.');
      }
      final decoded = jsonDecode(content.substring(start, end + 1));
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Meal analysis is not a JSON object.');
      }
      return Success(MealAnalysisResult.fromJson(decoded));
    } on FormatException catch (e) {
      return Err(AppFailure(
        code: FailureCode.invalidResponse,
        debugDetails: e.message,
      ));
    } on TypeError {
      // fromJson hit a wrong field type (e.g. String where num was expected).
      return const Err(AppFailure(
        code: FailureCode.invalidResponse,
        debugDetails: 'Meal JSON had unexpected field types.',
      ));
    }
  }
}