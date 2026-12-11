import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import '../models/ai_chat_message.dart';

abstract interface class AiChatRepository {
  Future<AppResult<String>> sendMessage({
    required String conversationId,
    required String message,
    required List<AiChatMessage> history,
    MealAnalysis? mealContext,
  });
}
