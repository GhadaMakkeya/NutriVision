import 'package:flutter_dotenv/flutter_dotenv.dart';

final String aiWorkflowBaseUrl = "https://mahmoud-me.app.n8n.cloud/webhook";

const String aiWorkflowPath = '/nutrivision-ai';
const String aiChatWorkflowPath = '/nutrivision-chat';
const String aiAlternativesWorkflowPath = '/nutrivision-alternatives';
final String analyzeMealUrl = '$aiWorkflowBaseUrl$aiWorkflowPath';
final String aiChatUrl = '$aiWorkflowBaseUrl$aiChatWorkflowPath';

const String pexelsApiKey = String.fromEnvironment(
  'PEXELS_API_KEY',
  defaultValue: '',
);

const String imagebbApiKey = String.fromEnvironment(
  'IMAGEBB_API_KEY',
  defaultValue: '',
);
