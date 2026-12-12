import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/quick_actions/launcher_quick_actions.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_composer.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_failure_banner.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_history_drawer.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_message_list.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/meal_context_banner.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/ai_chat_cubit.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({this.mealContext, this.chatId, super.key});

  final MealAnalysis? mealContext;
  final String? chatId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = AiChatCubit(
          getIt<AiChatRepository>(),
          getIt<FirestoreService>(),
          getIt<FirebaseAuthService>(),
          mealContext: mealContext,
          chatId: chatId,
        );
        if (chatId != null) {
          cubit.loadChat(chatId!);
        }
        return cubit;
      },
      child: _AiChatView(mealContext: mealContext),
    );
  }
}

class _AiChatView extends StatefulWidget {
  const _AiChatView({this.mealContext});

  final MealAnalysis? mealContext;

  @override
  State<_AiChatView> createState() => _AiChatViewState();
}

class _AiChatViewState extends State<_AiChatView> {
  late final TextEditingController _messageController;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final cubit = context.read<AiChatCubit>();
    final text = _messageController.text;
    if (text.trim().isEmpty ||
        cubit.state.isSending ||
        cubit.state.isLoadingHistory) {
      return;
    }
    _messageController.clear();
    cubit.sendMessage(text);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);

    return Scaffold(
      drawer: const ChatHistoryDrawer(),
      appBar: AppBar(
        title: Text(strings.aiChatTitle),
        leadingWidth: 96,
        leading: Builder(
          builder: (context) {
            final canPop = Navigator.of(context).canPop();
            final launchedFromShortcut =
                LauncherQuickActions.isShortcutNavigation(context);
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (canPop || launchedFromShortcut)
                  BackButton(
                    onPressed: () {
                      if (launchedFromShortcut) {
                        context.go(Routes.mainNavScreen);
                      } else {
                        context.pop();
                      }
                    },
                  ),
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ],
            );
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.mealContext != null)
              MealContextBanner(meal: widget.mealContext!),
            const Expanded(child: ChatMessageList()),
            const ChatFailureBanner(),
            ChatComposer(controller: _messageController, onSend: _sendMessage),
          ],
        ),
      ),
    );
  }
}
