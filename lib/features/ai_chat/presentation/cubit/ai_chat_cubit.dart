import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'ai_chat_state.dart';

class AiChatCubit extends Cubit<AiChatState> {
  AiChatCubit(this._repository, {this.mealContext, String? conversationId})
    : conversationId =
          conversationId ??
          DateTime.now().microsecondsSinceEpoch.toRadixString(36),
      super(const AiChatState());

  final AiChatRepository _repository;
  final MealAnalysis? mealContext;
  final String conversationId;

  Future<void> sendMessage(String rawMessage) async {
    if (isClosed || state.isSending) return;
    final message = rawMessage.trim();
    if (message.isEmpty) return;

    final previousMessages = List<AiChatMessage>.of(state.messages);
    final displayMessages = [
      ...previousMessages,
      AiChatMessage(role: AiChatRole.user, message: message),
    ];
    await _requestReply(
      message: message,
      history: previousMessages,
      displayMessages: displayMessages,
    );
  }

  Future<void> retryLastMessage() async {
    if (isClosed || state.isSending || state.messages.isEmpty) return;
    final lastMessage = state.messages.last;
    if (lastMessage.role != AiChatRole.user) return;

    await _requestReply(
      message: lastMessage.message,
      history: state.messages.sublist(0, state.messages.length - 1),
      displayMessages: state.messages,
    );
  }

  Future<void> _requestReply({
    required String message,
    required List<AiChatMessage> history,
    required List<AiChatMessage> displayMessages,
  }) async {
    emit(
      state.copyWith(
        messages: displayMessages,
        isSending: true,
        clearFailure: true,
      ),
    );

    final result = await _repository.sendMessage(
      conversationId: conversationId,
      message: message,
      history: history,
      mealContext: mealContext,
    );
    if (isClosed) return;

    result.when(
      onSuccess: (reply) => emit(
        state.copyWith(
          messages: [
            ...state.messages,
            AiChatMessage(role: AiChatRole.ai, message: reply),
          ],
          isSending: false,
          clearFailure: true,
        ),
      ),
      onError: (failure) =>
          emit(state.copyWith(isSending: false, failure: failure)),
    );
  }
}
