import 'package:flutter_dotenv/flutter_dotenv.dart';

<<<<<<< HEAD
final String aiWorkflowBaseUrl = "https://mahmoud-me.app.n8n.cloud/webhook";
=======
String get aiWorkflowBaseUrl => dotenv.isInitialized
    ? (dotenv.maybeGet('AI_WORKFLOW_BASE_URL')?.trim() ?? '')
    : '';
>>>>>>> origin/main

const String aiWorkflowPath = '/nutrivision-ai';
const String aiChatWorkflowPath = '/nutrivision-chat';
const String aiAlternativesWorkflowPath = '/nutrivision-alternatives';
String get analyzeMealUrl => '$aiWorkflowBaseUrl$aiWorkflowPath';
String get aiChatUrl => '$aiWorkflowBaseUrl$aiChatWorkflowPath';

const String pexelsApiKey = String.fromEnvironment(
  'PEXELS_API_KEY',
  defaultValue: '',
);

const String _dartDefineImagebbApiKey = String.fromEnvironment(
  'IMAGEBB_API_KEY',
  defaultValue: '',
);

String get imagebbApiKey {
  if (dotenv.isInitialized) {
    final fromDotEnv = dotenv.maybeGet('IMAGEBB_API_KEY')?.trim() ?? '';
    if (fromDotEnv.isNotEmpty) return fromDotEnv;
  }
  return _dartDefineImagebbApiKey.trim();
}
