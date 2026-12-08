import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/add_meal/data/models/meal_analysis.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';
import 'package:nutrivision/features/ai_chat/domain/repos/ai_chat_repository.dart';
import 'package:nutrivision/generated/l10n.dart';
import '../cubit/ai_chat_cubit.dart';
import '../cubit/ai_chat_state.dart';

class AiChatScreen extends StatelessWidget {
  const AiChatScreen({this.mealContext, super.key});

  final MealAnalysis? mealContext;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          AiChatCubit(getIt<AiChatRepository>(), mealContext: mealContext),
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
    if (text.trim().isEmpty || cubit.state.isSending) return;
    _messageController.clear();
    cubit.sendMessage(text);
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return Scaffold(
      appBar: AppBar(title: Text(strings.aiChatTitle)),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.mealContext != null)
              _MealContextBanner(meal: widget.mealContext!),
            Expanded(
              child: BlocBuilder<AiChatCubit, AiChatState>(
                builder: (context, state) {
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
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    itemCount:
                        state.messages.length + (state.isSending ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (state.isSending && index == 0) {
                        return Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            child: SizedBox(
                              width: 20.r,
                              height: 20.r,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.r,
                              ),
                            ),
                          ),
                        );
                      }
                      final messageIndex =
                          state.messages.length -
                          1 -
                          (index - (state.isSending ? 1 : 0));
                      return _ChatBubble(message: state.messages[messageIndex]);
                    },
                  );
                },
              ),
            ),
            BlocBuilder<AiChatCubit, AiChatState>(
              buildWhen: (previous, current) =>
                  previous.failure != current.failure ||
                  previous.isSending != current.isSending,
              builder: (context, state) {
                final failure = state.failure;
                if (failure == null) return const SizedBox.shrink();
                return Container(
                  width: double.infinity,
                  margin: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 8.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: colors.error.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: colors.error.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          failure.customMessage ??
                              failure.code.localizedMessage(strings),
                          style: AppTextStyles.font12Regular.copyWith(
                            color: colors.error,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: state.isSending
                            ? null
                            : context.read<AiChatCubit>().retryLastMessage,
                        child: Text(strings.retry),
                      ),
                    ],
                  ),
                );
              },
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 4.h, 14.w, 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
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
                        previous.isSending != current.isSending,
                    builder: (context, state) => IconButton.filled(
                      tooltip: strings.sendMessage,
                      onPressed: state.isSending ? null : _sendMessage,
                      icon: state.isSending
                          ? SizedBox(
                              width: 18.r,
                              height: 18.r,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.r,
                                color: colors.surface,
                              ),
                            )
                          : const Icon(Icons.send_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MealContextBanner extends StatelessWidget {
  const _MealContextBanner({required this.meal});

  final MealAnalysis meal;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final strings = S.of(context);
    final name = meal.name.trim().isEmpty ? strings.defaultMealName : meal.name;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: colors.primary100.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Icon(Icons.restaurant_rounded, color: colors.primary700),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              '$name · ${strings.caloriesWithUnit(meal.calories.toString())}',
              style: AppTextStyles.font13SemiBold.copyWith(color: colors.text),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final AiChatMessage message;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isUser = message.role == AiChatRole.user;

    return Align(
      alignment: isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        constraints: BoxConstraints(maxWidth: 300.w),
        margin: EdgeInsets.symmetric(vertical: 5.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isUser ? colors.primary700 : colors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: isUser ? null : Border.all(color: colors.border),
        ),
        child: Text(
          message.message,
          style: AppTextStyles.font14Regular.copyWith(
            color: isUser ? colors.surface : colors.text,
          ),
        ),
      ),
    );
  }
}
