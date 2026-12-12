import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/app_logger.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:quick_actions/quick_actions.dart';

/// Manages the actions shown when someone long-presses the app icon.
///
/// A selected action is kept until the router can open it for a verified user.
class LauncherQuickActions extends ChangeNotifier {
  LauncherQuickActions({this.quickActions = const QuickActions()});

  static final LauncherQuickActions instance = LauncherQuickActions();

  static const addMealType = 'add_meal';
  static const healthyAlternativesType = 'healthy_alternatives';
  static const aiChatType = 'ai_chat';
  static const sourceQueryParameter = 'source';
  static const launcherShortcutSource = 'launcher_shortcut';

  static bool isShortcutNavigation(BuildContext context) =>
      GoRouterState.of(context).uri.queryParameters[sourceQueryParameter] ==
      launcherShortcutSource;

  static const _shortcutIcons = {
    addMealType: 'quick_action_add_meal',
    healthyAlternativesType: 'quick_action_healthy_alternatives',
    aiChatType: 'quick_action_ai_chat',
  };

  final QuickActions quickActions;
  StreamSubscription<User?>? _authSubscription;
  StreamSubscription<Locale?>? _localeSubscription;
  Locale _locale = const Locale('en');
  String? _pendingRoute;
  int _updateGeneration = 0;
  bool _initialized = false;

  String? get pendingRoute => _pendingRoute;

  /// Starts listening for authentication and language changes.
  Future<void> initialize({
    required AuthRepository authRepository,
    required LocaleCubit localeCubit,
  }) async {
    if (_initialized) return;
    _initialized = true;
    _locale = _supportedLocale(
      localeCubit.state ?? WidgetsBinding.instance.platformDispatcher.locale,
    );

    try {
      await quickActions.initialize(handleShortcut);
    } on Object catch (error) {
      AppLogger.log('Could not initialize launcher actions: $error');
    }

    _localeSubscription = localeCubit.stream.listen((locale) {
      if (locale == null) return;
      _locale = _supportedLocale(locale);
      unawaited(_updateShortcuts(authRepository.currentUser));
    });
    _authSubscription = authRepository.userChanges.listen(
      (user) => unawaited(_updateShortcuts(user)),
      onError: (Object error, StackTrace stackTrace) {
        unawaited(_updateShortcuts(null));
        AppLogger.log('Could not read launcher action auth state: $error');
      },
    );

    await _updateShortcuts(authRepository.currentUser);
  }

  /// Stores an action until auth redirects have finished.
  void handleShortcut(String type) {
    final destination = switch (type) {
      addMealType => Routes.addMealScreen,
      healthyAlternativesType => Routes.healthyAlternativesScreen,
      aiChatType => Routes.aiChatScreen,
      _ => null,
    };
    if (destination == null) return;

    _pendingRoute = destination;
    notifyListeners();
  }

  /// Called by the router only after the user is signed in and verified.
  String? takePendingRoute() {
    final destination = _pendingRoute;
    _pendingRoute = null;
    return destination;
  }

  /// Leaves the action queued until auth has resolved and verification passes.
  String? takePendingRouteIfVerified({
    required bool authReady,
    required User? user,
  }) {
    if (!authReady || user == null || !user.emailVerified) return null;
    return takePendingRoute();
  }

  Future<void> _updateShortcuts(User? user) async {
    final generation = ++_updateGeneration;
    try {
      if (user == null || !user.emailVerified) {
        await quickActions.clearShortcutItems();
        return;
      }

      final previousDefaultLocale = Intl.defaultLocale;
      late final List<ShortcutItem> items;
      try {
        final strings = await S.load(_locale);
        items = [
          ShortcutItem(
            type: addMealType,
            localizedTitle: strings.addMealTitle,
            icon: _shortcutIcons[addMealType],
          ),
          ShortcutItem(
            type: healthyAlternativesType,
            localizedTitle: strings.healthyAlternativesTitle,
            icon: _shortcutIcons[healthyAlternativesType],
          ),
          ShortcutItem(
            type: aiChatType,
            localizedTitle: strings.navChat,
            icon: _shortcutIcons[aiChatType],
          ),
        ];
      } finally {
        Intl.defaultLocale = previousDefaultLocale;
      }
      if (generation != _updateGeneration) return;

      await quickActions.setShortcutItems(items);
    } on Object catch (error) {
      AppLogger.log('Could not update launcher actions: $error');
    }
  }

  Locale _supportedLocale(Locale? locale) {
    final languageCode = locale?.languageCode;
    return languageCode == 'ar' ? const Locale('ar') : const Locale('en');
  }

  @override
  void dispose() {
    unawaited(_authSubscription?.cancel());
    unawaited(_localeSubscription?.cancel());
    super.dispose();
  }
}
