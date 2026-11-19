
import 'package:dio/dio.dart';

import '../../config/groq_config.dart';
import '../../error/app_failure.dart';
import '../../error/app_result.dart';
import '../../error/failure_code.dart';
import '../../error/mappers/dio_failure_mapper.dart';

class GroqClient {
  GroqClient(this._dio);

  final Dio _dio;

  Future<AppResult<String>> createChatCompletion({
    required String model,
    required List<Map<String, dynamic>> messages,
    double temperature = 0.7,
    int maxCompletionTokens = 700,
    CancelToken? cancelToken,
  }) async {
    if (GroqConfig.apiKey.trim().isEmpty) {
      return const Err(
        AppFailure(code: FailureCode.notConfigured),
      );
    }

    try {
      final response = await _dio.post<dynamic>(
        GroqConfig.chatCompletionsPath,
        cancelToken: cancelToken,
        data: {
          'model': model,
          'messages': messages,
          'temperature': temperature,
          'max_completion_tokens': maxCompletionTokens,
        },
      );

      return Success(_extractContent(response.data));
    } on DioException catch (error) {
      return Err(DioFailureMapper.map(error));
    } on FormatException catch (error) {
      return Err(
        AppFailure(
          code: FailureCode.invalidResponse,
          debugDetails: error.message,
        ),
      );
    } catch (error) {
      return Err(
        AppFailure(
          code: FailureCode.unknown,
          debugDetails: error.runtimeType.toString(),
        ),
      );
    }
  }

  static String _extractContent(Object? data) {
    if (data is Map) {
      final choices = data['choices'];

      if (choices is List && choices.isNotEmpty) {
        final first = choices.first;
        final message = first is Map ? first['message'] : null;
        final content = message is Map ? message['content'] : null;

        if (content is String && content.trim().isNotEmpty) {
          return content.trim();
        }
      }
    }

    throw const FormatException(
      'Empty or malformed completion.',
    );
  }
}
