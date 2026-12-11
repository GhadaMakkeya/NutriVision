//
// Profile & Settings — identity (name/email/photo) is read from
// Firestore users/{uid} through ProfileCubit, seeded from Firebase
// Auth so it renders instantly. Personal Information edits name/photo
// and saves them back to Firestore; Dietary Preferences already does
// the same for preferences. The remaining rows have no screens yet.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';
import 'package:nutrivision/core/theme/app_texts/app_text_styles.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/features/profile/presentation/cubits/profile_cubit.dart';
import 'package:nutrivision/features/profile/presentation/cubits/profile_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: _ProfileView(onBack: onBack),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: onBack),
        title: Text(strings.profileSettingsTitle),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
          child: Column(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final rawName = state.name.trim();
                  final email = state.email.trim();
                  final name = rawName.isNotEmpty
                      ? rawName
                      : email.contains('@')
                      ? email.substring(0, email.indexOf('@'))
                      : strings.unknownUser;
                  return _ProfileIdentity(
                    name: name,
                    email: email.isEmpty ? strings.emailUnavailable : email,
                    imageUrl: state.imageUrl,
                  );
                },
              ),
              SizedBox(height: 28.h),
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 18.r,
                      offset: Offset(0, 6.h),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.personalInformation,
                        icon: Icons.person_outline_rounded,
                        onTap: () async {
                          final changed = await context.push<bool>(
                            Routes.personalInformationScreen,
                          );
                          if (changed == true && context.mounted) {
                            context.read<ProfileCubit>().loadProfile();
                          }
                        },
                      ),
                    ),
                    _menuDivider(colors),
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.dietaryPreferencesTitle,
                        icon: Icons.restaurant_menu_rounded,
                        onTap: () =>
                            context.push(Routes.dietaryPreferencesScreen),
                      ),
                    ),
                    _menuDivider(colors),
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.healthGoals,
                        icon: Icons.flag_outlined,
                      ),
                    ),
                    _menuDivider(colors),
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.notifications,
                        icon: Icons.notifications_none_rounded,
                        onTap: () => context.push(Routes.notificationsScreen),
                      ),
                    ),
                    _menuDivider(colors),
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.appSettings,
                        icon: Icons.settings_outlined,
                        onTap: () => context.push(Routes.appSettingsScreen),
                      ),
                    ),
                    _menuDivider(colors),
                    _ProfileMenuRow(
                      item: _ProfileMenuItemData(
                        label: strings.helpSupport,
                        icon: Icons.help_outline_rounded,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuDivider(CustomAppColors colors) => Divider(
    height: 1,
    indent: 60.w,
    endIndent: 16.w,
    color: colors.divider.withValues(alpha: 0.7),
  );
}

class _ProfileIdentity extends StatelessWidget {
  const _ProfileIdentity({
    required this.name,
    required this.email,
    this.imageUrl,
  });

  final String name;
  final String email;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final hasImage = imageUrl?.trim().isNotEmpty == true;

    return Column(
      children: [
        Container(
          width: 92.r,
          height: 92.r,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.primary100,
            border: Border.all(color: colors.surface, width: 4.r),
            boxShadow: [
              BoxShadow(
                color: colors.primary700.withValues(alpha: 0.12),
                blurRadius: 18.r,
                offset: Offset(0, 6.h),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: hasImage
              ? Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _profilePlaceholder(colors),
                )
              : _profilePlaceholder(colors),
        ),
        SizedBox(height: 14.h),
        Text(
          name,
          textAlign: TextAlign.center,
          style: AppTextStyles.font20Bold.copyWith(color: colors.text),
        ),
        SizedBox(height: 4.h),
        Text(
          email,
          textAlign: TextAlign.center,
          style: AppTextStyles.font14Regular.copyWith(color: colors.muted),
        ),
      ],
    );
  }

  Widget _profilePlaceholder(CustomAppColors colors) =>
      Icon(Icons.person_rounded, size: 48.r, color: colors.primary700);
}

class _ProfileMenuItemData {
  const _ProfileMenuItemData({
    required this.label,
    required this.icon,
    this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({required this.item});

  final _ProfileMenuItemData item;

  @override
  Widget build(BuildContext context) {
    final colors = context.customAppColors;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Row(
          children: [
            Icon(item.icon, size: 23.r, color: colors.primary700),
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                item.label,
                style: AppTextStyles.font14Medium.copyWith(
                  color: colors.primary800,
                ),
              ),
            ),
            Icon(
              isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
              size: 22.r,
              color: colors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
