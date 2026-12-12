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
  int _historyLoadRequestId = 0;
  int _conversationGeneration = 0;

  void startNewChat() {
    if (isClosed) return;
    _historyLoadRequestId++;
    _conversationGeneration++;
    chatId = null;
    emit(
      state.copyWith(
        messages: const [],
        isSending: false,
        isLoadingHistory: false,
        historyLoadFailed: false,
        clearFailure: true,
      ),
    );
  }

  Future<void> loadChat(String chatId) async {
    final requestId = ++_historyLoadRequestId;
    _conversationGeneration++;
    this.chatId = chatId;
    emit(
      state.copyWith(
        messages: const [],
        isSending: false,
        isLoadingHistory: true,
        historyLoadFailed: false,
        clearFailure: true,
      ),
    );

    final user = _authService.currentUser;
    if (user == null) {
      if (isClosed || requestId != _historyLoadRequestId) return;
      emit(state.copyWith(isLoadingHistory: false, historyLoadFailed: true));
      return;
    }

    try {
      final chatMessages = await _firestoreService
          .watchMessages(userId: user.uid, chatId: chatId)
          .first;

      if (isClosed || requestId != _historyLoadRequestId) return;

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

      emit(
        state.copyWith(
          messages: messages,
          isLoadingHistory: false,
          historyLoadFailed: false,
        ),
      );
    } catch (error) {
      if (isClosed || requestId != _historyLoadRequestId) return;
      debugPrint('AI chat Firestore load failed: $error');
      emit(
        state.copyWith(
          messages: const [],
          isLoadingHistory: false,
          historyLoadFailed: true,
        ),
      );
    }
  }

  Future<void> retryLoadChat() async {
    final currentChatId = chatId;
    if (isClosed || currentChatId == null || state.isLoadingHistory) return;
    await loadChat(currentChatId);
  }

  Future<void> sendMessage(String rawMessage) async {
    if (isClosed || state.isSending || state.isLoadingHistory) return;
    final message = rawMessage.trim();
    if (message.isEmpty) return;

    final conversationGeneration = _conversationGeneration;
    final previousMessages = List<AiChatMessage>.of(state.messages);
    final displayMessages = [
      ...previousMessages,
      AiChatMessage(role: AiChatRole.user, message: message),
    ];
    emit(
      state.copyWith(
        messages: displayMessages,
        isSending: true,
        historyLoadFailed: false,
        clearFailure: true,
      ),
    );

    await _persistUserMessage(
      message,
      conversationGeneration: conversationGeneration,
    );
    if (isClosed || conversationGeneration != _conversationGeneration) return;

    await _requestReply(
      message: message,
      history: previousMessages,
      displayMessages: displayMessages,
      conversationGeneration: conversationGeneration,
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
      conversationGeneration: _conversationGeneration,
    );
  }

  Future<void> _requestReply({
    required String message,
    required List<AiChatMessage> history,
    required List<AiChatMessage> displayMessages,
    required int conversationGeneration,
  }) async {
    emit(
      state.copyWith(
        messages: displayMessages,
        isSending: true,
        historyLoadFailed: false,
        clearFailure: true,
      ),
    );

    final result = await _repository.sendMessage(
      conversationId: conversationId,
      message: message,
      history: history,
      mealContext: mealContext,
    );
    if (isClosed || conversationGeneration != _conversationGeneration) return;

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

  Future<void> _persistUserMessage(
    String message, {
    required int conversationGeneration,
  }) async {
    final user = _authService.currentUser;
    if (user == null) return;

    try {
      if (chatId == null) {
        final newChatId = await _firestoreService.createChat(
          userId: user.uid,
          title: message.length > 60
              ? message.substring(0, 60).trim()
              : message,
        );
        if (isClosed || conversationGeneration != _conversationGeneration) {
          return;
        }
        chatId = newChatId;
      }

      if (isClosed || conversationGeneration != _conversationGeneration) {
        return;
      }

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
