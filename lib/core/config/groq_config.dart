class GroqConfig {
  const GroqConfig._();

  static const String baseUrl = 'https://api.groq.com/openai/v1/';
  static const String chatCompletionsPath = 'chat/completions';

  static const String apiKey = ''; // use dotenv to load this from .env file

  static const String chatModel = 'openai/gpt-oss-120b';
  static const String visionModel = 'qwen/qwen3.8-27b';
}
