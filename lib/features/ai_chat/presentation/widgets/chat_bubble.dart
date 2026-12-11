import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/ai_chat/domain/models/ai_chat_message.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});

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
