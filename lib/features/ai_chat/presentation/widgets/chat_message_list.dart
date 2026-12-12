import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_cubit.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_state.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_bubble.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_history_loading.dart';
import 'package:nutrivision/features/ai_chat/presentation/widgets/chat_typing_indicator.dart';
import 'package:nutrivision/generated/l10n.dart';

class ChatMessageList extends StatelessWidget {
  const ChatMessageList({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return BlocBuilder<AiChatCubit, AiChatState>(
      buildWhen: (previous, current) =>
          previous.messages != current.messages ||
          previous.isSending != current.isSending ||
          previous.isLoadingHistory != current.isLoadingHistory ||
          previous.historyLoadFailed != current.historyLoadFailed,
      builder: (context, state) {
        if (state.isLoadingHistory) {
          return ChatHistoryLoading(semanticLabel: strings.chatHistoryLoading);
        }

        if (state.historyLoadFailed) {
          return ChatHistoryLoadFailure(
            message: strings.chatHistoryLoadError,
            retryLabel: strings.retry,
            onRetry: context.read<AiChatCubit>().retryLoadChat,
          );
        }

        if (state.messages.isEmpty && !state.isSending) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(28.r),
              child: Text(
                strings.aiChatWelcome,
                textAlign: TextAlign.center,
                style: AppTextStyles.font14Regular.copyWith(
                  color: colors.muted,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          reverse: true,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          itemCount: state.messages.length + (state.isSending ? 1 : 0),
          itemBuilder: (context, index) {
            if (state.isSending && index == 0) {
              return ChatTypingIndicator(semanticLabel: strings.aiChatTyping);
            }

            final messageIndex =
                state.messages.length - 1 - (index - (state.isSending ? 1 : 0));
            return ChatBubble(message: state.messages[messageIndex]);
          },
        );
      },
    );
  }
}
