enum GroqChatRole { user, assistant }

class GroqChatMessage {
  const GroqChatMessage({required this.role, required this.content});

  const GroqChatMessage.user(String content)
    : this(role: GroqChatRole.user, content: content);

  const GroqChatMessage.assistant(String content)
    : this(role: GroqChatRole.assistant, content: content);

  final GroqChatRole role;
  final String content;

  Map<String, dynamic> toJson() => {'role': role.name, 'content': content};

  factory GroqChatMessage.fromJson(Map<String, dynamic> json) {
    final roleValue = json['role'];
    final contentValue = json['content'];
    final role = switch (roleValue) {
      'user' => GroqChatRole.user,
      'assistant' => GroqChatRole.assistant,
      _ => throw FormatException('Unsupported Groq chat role: $roleValue'),
    };
    if (contentValue is! String) {
      throw const FormatException('Groq chat message content must be text.');
    }
    return GroqChatMessage(role: role, content: contentValue);
  }
}
