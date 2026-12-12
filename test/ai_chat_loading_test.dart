import 'dart:async';
import 'dart:collection';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';
import 'package:nutrivision/features/ai_chat/domain/models/chat_models.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_cubit.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_composer.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_history_loading.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_message_list.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_typing_indicator.dart';
import 'package:nutrivision/generated/l10n.dart';

void main() {
  group('AiChatCubit history loading', () {
    test('loads history and exposes a retryable failure state', () async {
      final firestore = _FakeFirestoreService();
      final retryController = StreamController<List<ChatMessage>>();
      firestore.enqueue(
        'saved-chat',
        Stream<List<ChatMessage>>.error(StateError('offline')),
      );
      firestore.enqueue('saved-chat', retryController.stream);
      final cubit = _createCubit(firestore);
      addTearDown(cubit.close);
      addTearDown(retryController.close);

      final firstLoad = cubit.loadChat('saved-chat');
      expect(cubit.state.isLoadingHistory, isTrue);
      await firstLoad;
      expect(cubit.state.isLoadingHistory, isFalse);
      expect(cubit.state.historyLoadFailed, isTrue);

      final retry = cubit.retryLoadChat();
      expect(cubit.state.isLoadingHistory, isTrue);
      expect(cubit.state.historyLoadFailed, isFalse);
      retryController.add([
        const ChatMessage(
          id: 'm1',
          text: 'Saved question',
          role: MessageRole.user,
        ),
      ]);
      await retry;

      expect(cubit.state.isLoadingHistory, isFalse);
      expect(cubit.state.historyLoadFailed, isFalse);
      expect(cubit.state.messages.single.message, 'Saved question');
    });

    test('ignores a stale result when another chat is selected', () async {
      final firestore = _FakeFirestoreService();
      final oldChat = StreamController<List<ChatMessage>>();
      final selectedChat = StreamController<List<ChatMessage>>();
      firestore.enqueue('old-chat', oldChat.stream);
      firestore.enqueue('selected-chat', selectedChat.stream);
      final cubit = _createCubit(firestore);
      addTearDown(cubit.close);
      addTearDown(oldChat.close);
      addTearDown(selectedChat.close);

      final oldLoad = cubit.loadChat('old-chat');
      final selectedLoad = cubit.loadChat('selected-chat');
      selectedChat.add([
        const ChatMessage(
          id: 'selected',
          text: 'Current conversation',
          role: MessageRole.ai,
        ),
      ]);
      await selectedLoad;

      oldChat.add([
        const ChatMessage(
          id: 'stale',
          text: 'Outdated conversation',
          role: MessageRole.ai,
        ),
      ]);
      await oldLoad;

      expect(cubit.chatId, 'selected-chat');
      expect(cubit.state.messages.single.message, 'Current conversation');
      expect(cubit.state.historyLoadFailed, isFalse);
    });
  });

  testWidgets('typing and history loading labels support English and Arabic', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();

    for (final locale in const [Locale('en'), Locale('ar')]) {
      final strings = await S.delegate.load(locale);

      await tester.pumpWidget(
        _localizedApp(
          locale: locale,
          child: ChatTypingIndicator(semanticLabel: strings.aiChatTyping),
        ),
      );
      expect(find.bySemanticsLabel(strings.aiChatTyping), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        _localizedApp(
          locale: locale,
          child: ChatHistoryLoading(semanticLabel: strings.chatHistoryLoading),
        ),
      );
      expect(find.bySemanticsLabel(strings.chatHistoryLoading), findsOneWidget);
      expect(tester.takeException(), isNull);
    }

    semantics.dispose();
  });

  testWidgets('history failure offers a working retry action in both locales', (
    tester,
  ) async {
    var retryCount = 0;

    for (final locale in const [Locale('en'), Locale('ar')]) {
      final strings = await S.delegate.load(locale);
      await tester.pumpWidget(
        _localizedApp(
          locale: locale,
          child: ChatHistoryLoadFailure(
            message: strings.chatHistoryLoadError,
            retryLabel: strings.retry,
            onRetry: () => retryCount++,
          ),
        ),
      );

      expect(find.text(strings.chatHistoryLoadError), findsOneWidget);
      await tester.tap(find.text(strings.retry));
      expect(retryCount, locale.languageCode == 'en' ? 1 : 2);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('shows the typing bubble until the complete reply arrives', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final reply = Completer<AppResult<String>>();
    final cubit = _createCubit(
      _FakeFirestoreService(),
      repository: _FakeAiChatRepository(replyCompleter: reply),
      authenticated: false,
    );
    addTearDown(cubit.close);
    final strings = await S.delegate.load(const Locale('en'));
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final sendFuture = cubit.sendMessage('How much protein do I need?');

    await tester.pumpWidget(
      _localizedApp(
        locale: const Locale('en'),
        child: BlocProvider.value(
          value: cubit,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 300, child: ChatMessageList()),
              ChatComposer(controller: controller, onSend: () {}),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.bySemanticsLabel(strings.aiChatTyping), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byTooltip(strings.aiChatTyping), findsOneWidget);
    expect(find.text('How much protein do I need?'), findsOneWidget);

    reply.complete(const Success('Build meals around balanced protein.'));
    await sendFuture;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.bySemanticsLabel(strings.aiChatTyping), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byTooltip(strings.sendMessage), findsOneWidget);
    expect(find.text('Build meals around balanced protein.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });
}

AiChatCubit _createCubit(
  _FakeFirestoreService firestore, {
  AiChatRepository? repository,
  bool authenticated = true,
}) => AiChatCubit(
  repository ?? _FakeAiChatRepository(),
  firestore,
  _FakeAuthService(authenticated ? _FakeUser() : null),
);

Widget _localizedApp({required Locale locale, required Widget child}) =>
    ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, _) => MaterialApp(
        locale: locale,
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: getLightTheme(),
        home: Scaffold(body: Center(child: child)),
      ),
    );

class _FakeAiChatRepository implements AiChatRepository {
  _FakeAiChatRepository({this.replyCompleter});

  final Completer<AppResult<String>>? replyCompleter;

  @override
  Future<AppResult<String>> sendMessage({
    required String conversationId,
    required String message,
    required List<AiChatMessage> history,
    MealAnalysis? mealContext,
  }) => replyCompleter?.future ?? Future.value(const Success('Reply'));
}

class _FakeFirestoreService extends Fake implements FirestoreService {
  final Map<String, Queue<Stream<List<ChatMessage>>>> _streams = {};

  void enqueue(String chatId, Stream<List<ChatMessage>> stream) {
    (_streams[chatId] ??= Queue<Stream<List<ChatMessage>>>()).add(stream);
  }

  @override
  Stream<List<ChatMessage>> watchMessages({
    required String userId,
    required String chatId,
  }) => _streams[chatId]!.removeFirst();
}

class _FakeAuthService extends Fake implements FirebaseAuthService {
  _FakeAuthService(this.currentUser);

  @override
  final User? currentUser;
}

class _FakeUser extends Fake implements User {
  @override
  String get uid => 'test-user';
}
