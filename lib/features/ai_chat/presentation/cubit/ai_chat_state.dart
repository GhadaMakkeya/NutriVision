import 'package:equatable/equatable.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';

final class AiChatState extends Equatable {
  const AiChatState({
    this.messages = const [],
    this.isSending = false,
    this.isLoadingHistory = false,
    this.historyLoadFailed = false,
    this.failure,
  });

  final List<AiChatMessage> messages;
  final bool isSending;
  final bool isLoadingHistory;
  final bool historyLoadFailed;
  final AppFailure? failure;

  AiChatState copyWith({
    List<AiChatMessage>? messages,
    bool? isSending,
    bool? isLoadingHistory,
    bool? historyLoadFailed,
    AppFailure? failure,
    bool clearFailure = false,
  }) {
    return AiChatState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      historyLoadFailed: historyLoadFailed ?? this.historyLoadFailed,
      failure: clearFailure ? null : failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [
    messages,
    isSending,
    isLoadingHistory,
    historyLoadFailed,
    failure,
  ];
}
