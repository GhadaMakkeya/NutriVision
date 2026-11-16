import 'package:dio/dio.dart';

import '../../config/groq_config.dart';
import '../../error/app_failure.dart';
import '../../error/app_result.dart';
import '../../error/failure_code.dart';
import 'groq_client.dart';

class GroqChatService {
  GroqChatService(this._client);

  final GroqClient _client;

  static const int _maxHistoryMessages = 20;

  static const String _systemPrompt = '''
You are NutriVision, an assistant for nutrition, diet, food, hydration, meal
planning, and general health and wellness education. Answer only questions that
are related to these topics. If asked about an unrelated topic, briefly and
politely say you can only help with nutrition, diet, or health questions.

Give practical, balanced, non-judgmental information. Be clear about uncertainty
and do not present estimates as exact. You are not a medical professional: do
not diagnose conditions, prescribe medication, or recommend changing a treatment
plan. For personal symptoms or medical decisions, encourage the user to consult
a qualified healthcare professional. For emergencies, advise contacting local
emergency services. Avoid extreme dieting or advice that could promote disordered
eating; respond with care and encourage professional support when appropriate.

Reply in the same language the user writes in (Arabic or English).
''';

  Future<AppResult<String>> sendMessage({
    required List<Map<String, dynamic>> conversationHistory,
    required String userMessage,
    CancelToken? cancelToken,
  }) {
    final message = userMessage.trim();
    if (message.isEmpty) {
      return Future.value(
        const Err(AppFailure(code: FailureCode.invalidInput)),
      );
    }

    final priorMessages = conversationHistory
        .where((message) =>
            message['role'] == 'user' || message['role'] == 'assistant')
        .toList();
    final history = priorMessages.length > _maxHistoryMessages
        ? priorMessages.sublist(priorMessages.length - _maxHistoryMessages)
        : priorMessages;

    return _client.createChatCompletion(
      model: GroqConfig.chatModel,
      temperature: 0.7,
      cancelToken: cancelToken,
      messages: [
        {'role': 'system', 'content': _systemPrompt},
        ...history,
        {'role': 'user', 'content': message},
      ],
    );
  }
}
