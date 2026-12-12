import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_cubit.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class ChatComposer extends StatelessWidget {
  const ChatComposer({
    super.key,
    required this.controller,
    required this.onSend,
  });

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 4.h, 14.w, 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              decoration: InputDecoration(
                hintText: strings.aiChatInputHint,
                filled: true,
                fillColor: colors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.r),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          BlocBuilder<AiChatCubit, AiChatState>(
            buildWhen: (previous, current) =>
                previous.isSending != current.isSending ||
                previous.isLoadingHistory != current.isLoadingHistory,
            builder: (context, state) {
              final isBusy = state.isSending || state.isLoadingHistory;
              final tooltip = state.isSending
                  ? strings.aiChatTyping
                  : state.isLoadingHistory
                  ? strings.chatHistoryLoading
                  : strings.sendMessage;

              return IconButton.filled(
                tooltip: tooltip,
                onPressed: isBusy ? null : onSend,
                style: IconButton.styleFrom(
                  backgroundColor: colors.primary700,
                  foregroundColor: colors.surface,
                  disabledBackgroundColor: colors.primary700,
                  disabledForegroundColor: colors.surface,
                ),
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  switchInCurve: Curves.easeOutBack,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  ),
                  child: isBusy
                      ? SizedBox(
                          key: const ValueKey('chat-send-loading'),
                          width: 18.r,
                          height: 18.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.r,
                            color: colors.surface,
                          ),
                        )
                      : Icon(
                          Icons.send_rounded,
                          key: const ValueKey('chat-send-idle'),
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
