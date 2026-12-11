import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/localization/language_switcher.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_cubit.dart';
import 'package:nutrivision/core/theme/theme_manager/theme_extensions.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/generated/l10n.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  static const _appVersion = '1.0.0+1';

  Future<void> _switchAccount() => _logoutAndNavigate();

  Future<void> _confirmSignOut() async {
    final strings = S.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.accountSignOutConfirmationTitle),
        content: Text(strings.accountSignOutConfirmationMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(strings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(strings.accountSignOut),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _logoutAndNavigate();
    }
  }

  Future<void> _logoutAndNavigate() async {
    final result = await getIt<AuthRepository>().logout();
    if (!mounted) return;

    result.when<void>(
      onSuccess: (_) => context.go(Routes.loginScreen),
      onError: (_) =>
          AppSnackBar.showError(context, S.of(context).accountSignOutFailure),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    final colors = context.customAppColors;
    final email =
        getIt<AuthRepository>().currentUser?.email ?? strings.emailUnavailable;

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(strings.appSettings),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.appSettingsPreferences,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 8.h),
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.5),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(strings.languageLabel),
                      trailing: const LanguageSwitcher(),
                    ),
                    Divider(height: 1, color: colors.divider),
                    BlocBuilder<ThemeCubit, ThemeMode>(
                      builder: (context, themeMode) {
                        return ListTile(
                          leading: const Icon(Icons.palette_outlined),
                          title: Text(strings.appSettingsTheme),
                          subtitle: Text(_themeLabel(strings, themeMode)),
                          trailing: PopupMenuButton<ThemeMode>(
                            tooltip: strings.appSettingsTheme,
                            onSelected: (mode) =>
                                context.read<ThemeCubit>().updateTheme(mode),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: ThemeMode.system,
                                child: Text(strings.appSettingsThemeSystem),
                              ),
                              PopupMenuItem(
                                value: ThemeMode.light,
                                child: Text(strings.appSettingsThemeLight),
                              ),
                              PopupMenuItem(
                                value: ThemeMode.dark,
                                child: Text(strings.appSettingsThemeDark),
                              ),
                            ],
                            icon: const Icon(Icons.expand_more),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                strings.appSettingsAbout,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 8.h),
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.5),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.apps_rounded),
                      title: Text(strings.appSettingsAppName),
                      trailing: Text(strings.appName),
                    ),
                    Divider(height: 1, color: colors.divider),
                    ListTile(
                      leading: const Icon(Icons.info_outline_rounded),
                      title: Text(strings.appSettingsVersion),
                      trailing: const Text(_appVersion),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                strings.accountSectionTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SizedBox(height: 8.h),
              Container(
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: colors.border.withValues(alpha: 0.5),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: Text(strings.emailAddress),
                      subtitle: Text(email),
                    ),
                    Divider(height: 1, color: colors.divider),
                    ListTile(
                      leading: const Icon(Icons.switch_account_outlined),
                      title: Text(strings.accountSwitch),
                      onTap: _switchAccount,
                    ),
                    Divider(height: 1, color: colors.divider),
                    ListTile(
                      leading: Icon(Icons.logout_rounded, color: colors.error),
                      title: Text(
                        strings.accountSignOut,
                        style: TextStyle(color: colors.error),
                      ),
                      onTap: _confirmSignOut,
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

  String _themeLabel(S strings, ThemeMode mode) => switch (mode) {
    ThemeMode.system => strings.appSettingsThemeSystem,
    ThemeMode.light => strings.appSettingsThemeLight,
    ThemeMode.dark => strings.appSettingsThemeDark,
  };
}
