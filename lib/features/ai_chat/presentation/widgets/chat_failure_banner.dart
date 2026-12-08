import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_cubit.dart';
import 'package:nutrivision/features/ai_chat/presentation/cubit/ai_chat_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class ChatFailureBanner extends StatelessWidget {
  const ChatFailureBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return BlocBuilder<AiChatCubit, AiChatState>(
      buildWhen: (previous, current) =>
          previous.failure != current.failure ||
          previous.isSending != current.isSending,
      builder: (context, state) {
        final failure = state.failure;
        if (failure == null) return const SizedBox.shrink();

        return Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 8.h),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: colors.error.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: colors.error.withValues(alpha: 0.25)),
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
    );
  }
}
