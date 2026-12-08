import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/add_meal/data/services/meal_analysis_service.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';

class AiChatRepositoryImpl implements AiChatRepository {
  const AiChatRepositoryImpl(this._service);

  final MealAnalysisService _service;

  @override
  Future<AppResult<String>> sendMessage({
    required String conversationId,
    required String message,
    required List<AiChatMessage> history,
    MealAnalysis? mealContext,
  }) async {
    try {
      final recentHistory = history.length <= 20
          ? history
          : history.sublist(history.length - 20);
      final reply = await _service.sendChatMessage(
        message: message,
        history: recentHistory
            .map((message) => message.toApiJson())
            .toList(growable: false),
        mealContext: mealContext == null ? null : _mealContextJson(mealContext),
      );
      return Success(reply);
    } on MealAnalysisException catch (e) {
      return Err(
        AppFailure(
          code: e.code,
          statusCode: e.statusCode,
          customMessage: e.serverMessage,
        ),
      );
    } catch (e) {
      return Err(
        AppFailure(code: FailureCode.unknown, debugDetails: e.toString()),
      );
    }
  }

  Map<String, dynamic> _mealContextJson(MealAnalysis meal) => {
    'name': meal.name,
    'calories': meal.calories,
    'health_label': meal.healthLabel,
    'macros': {
      'protein_g': meal.macros.proteinG,
      'carbs_g': meal.macros.carbsG,
      'fat_g': meal.macros.fatG,
    },
    'health_score': meal.healthScore,
  };
}
