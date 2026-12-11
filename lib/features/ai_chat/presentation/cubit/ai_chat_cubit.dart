import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'package:nutrivision/features/ai_chat/domain/models/chat_models.dart';
import 'ai_chat_state.dart';

class AiChatCubit extends Cubit<AiChatState> {
  AiChatCubit(
    this._repository,
    this._firestoreService,
    this._authService, {
    this.mealContext,
    this.chatId,
    String? conversationId,
  }) : conversationId =
           conversationId ??
           DateTime.now().microsecondsSinceEpoch.toRadixString(36),
       super(const AiChatState());

  final AiChatRepository _repository;
  final FirestoreService _firestoreService;
  final FirebaseAuthService _authService;
  final MealAnalysis? mealContext;
  final String conversationId;
  String? chatId;

  void startNewChat() {
    if (isClosed) return;
    chatId = null;
    emit(
      state.copyWith(messages: const [], isSending: false, clearFailure: true),
    );
  }

  Future<void> loadChat(String chatId) async {
    this.chatId = chatId;

    final user = _authService.currentUser;
    if (user == null) return;

    try {
      final chatMessages = await _firestoreService
          .watchMessages(userId: user.uid, chatId: chatId)
          .first;

      if (isClosed) return;

      final messages = chatMessages
          .map(
            (chatMessage) => AiChatMessage(
              role: chatMessage.role == MessageRole.user
                  ? AiChatRole.user
                  : AiChatRole.ai,
              message: chatMessage.text,
            ),
          )
          .toList();

      emit(state.copyWith(messages: messages));
    } catch (error) {
      if (isClosed) return;
      debugPrint('AI chat Firestore load failed: $error');
      emit(state.copyWith(messages: const []));
    }
  }

  Future<void> sendMessage(String rawMessage) async {
    if (isClosed || state.isSending) return;
    final message = rawMessage.trim();
    if (message.isEmpty) return;

    await _persistUserMessage(message);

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

    if (result.isSuccess) {
      final reply = result.dataOrNull!;
      emit(
        state.copyWith(
          messages: [
            ...state.messages,
            AiChatMessage(role: AiChatRole.ai, message: reply),
          ],
          isSending: false,
          clearFailure: true,
        ),
      );
      await _persistAiMessage(reply);
    } else {
      final failure = result.failureOrNull!;
      emit(state.copyWith(isSending: false, failure: failure));
    }
  }

  Future<void> _persistUserMessage(String message) async {
    final user = _authService.currentUser;
    if (user == null) return;

    try {
      chatId ??= await _firestoreService.createChat(
        userId: user.uid,
        title: message.length > 60 ? message.substring(0, 60).trim() : message,
      );

      await _firestoreService.sendMessage(
        userId: user.uid,
        chatId: chatId!,
        text: message,
        role: MessageRole.user,
      );
    } catch (error) {
      debugPrint('AI chat Firestore persistence failed: $error');
    }
  }

  Future<void> _persistAiMessage(String reply) async {
    final user = _authService.currentUser;
    if (user == null || chatId == null) return;

    try {
      await _firestoreService.sendMessage(
        userId: user.uid,
        chatId: chatId!,
        text: reply,
        role: MessageRole.ai,
      );
    } catch (error) {
      debugPrint('AI chat Firestore persistence failed: $error');
    }
  }
}
