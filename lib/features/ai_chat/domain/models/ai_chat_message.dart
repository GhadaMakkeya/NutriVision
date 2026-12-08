import 'package:equatable/equatable.dart';

enum AiChatRole { user, ai }

final class AiChatMessage extends Equatable {
  const AiChatMessage({required this.role, required this.message});

  final AiChatRole role;
  final String message;

  Map<String, String> toApiJson() => {
    'role': role == AiChatRole.ai ? 'assistant' : 'user',
    'content': message,
  };

  @override
  List<Object?> get props => [role, message];
}
