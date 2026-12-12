import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/quick_actions/launcher_quick_actions.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeUser extends Fake implements User {
  _FakeUser(this.emailVerified);

  @override
  final bool emailVerified;
}

class _FakeAuthRepository extends Fake implements AuthRepository {
  _FakeAuthRepository(this.currentUser);

  final StreamController<User?> _userChanges =
      StreamController<User?>.broadcast();
  @override
  User? currentUser;

  @override
  Stream<User?> get userChanges => _userChanges.stream;

  void emitUser(User? user) {
    currentUser = user;
    _userChanges.add(user);
  }

  Future<void> close() => _userChanges.close();
}

class _FakeQuickActions extends QuickActions {
  QuickActionHandler? handler;
  List<ShortcutItem> items = [];
  final StreamController<List<ShortcutItem>> itemUpdates =
      StreamController<List<ShortcutItem>>.broadcast();

  @override
  Future<void> initialize(QuickActionHandler handler) async {
    this.handler = handler;
  }

  @override
  Future<void> setShortcutItems(List<ShortcutItem> items) async {
    this.items = items;
    itemUpdates.add(items);
  }

  @override
  Future<void> clearShortcutItems() async {
    items = [];
    itemUpdates.add(items);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('shortcut selection waits for verified authentication', () {
    final shortcuts = LauncherQuickActions();

    shortcuts.handleShortcut(LauncherQuickActions.aiChatType);
    expect(shortcuts.pendingRoute, Routes.aiChatScreen);
    expect(
      shortcuts.takePendingRouteIfVerified(
        authReady: false,
        user: _FakeUser(true),
      ),
      isNull,
    );
    expect(
      shortcuts.takePendingRouteIfVerified(
        authReady: true,
        user: _FakeUser(false),
      ),
      isNull,
    );
    expect(shortcuts.pendingRoute, Routes.aiChatScreen);
    expect(
      shortcuts.takePendingRouteIfVerified(
        authReady: true,
        user: _FakeUser(true),
      ),
      Routes.aiChatScreen,
    );
    expect(shortcuts.pendingRoute, isNull);

    shortcuts.handleShortcut('unknown_action');
    expect(shortcuts.pendingRoute, isNull);
    shortcuts.dispose();
  });

  test(
    'verified users receive localized shortcuts; others receive none',
    () async {
      final authRepository = _FakeAuthRepository(_FakeUser(true));
      final localeCubit = LocaleCubit(CachHelper());
      final plugin = _FakeQuickActions();
      final shortcuts = LauncherQuickActions(quickActions: plugin);
      addTearDown(() async {
        shortcuts.dispose();
        await localeCubit.close();
        await authRepository.close();
        await plugin.itemUpdates.close();
      });

      await shortcuts.initialize(
        authRepository: authRepository,
        localeCubit: localeCubit,
      );

      expect(plugin.items, hasLength(3));
      expect(
        plugin.items.map((item) => item.type),
        [
          LauncherQuickActions.addMealType,
          LauncherQuickActions.healthyAlternativesType,
          LauncherQuickActions.aiChatType,
        ],
      );
      expect(
        plugin.items.every(
          (item) => item.icon?.startsWith('quick_action_') ?? false,
        ),
        isTrue,
      );

      final arabicUpdate = plugin.itemUpdates.stream.first;
      await localeCubit.setLocale(const Locale('ar'));
      final arabicItems = await arabicUpdate;
      expect(arabicItems.first.localizedTitle, 'إضافة وجبة');

      final loggedOutUpdate = plugin.itemUpdates.stream.first;
      authRepository.emitUser(null);
      expect(await loggedOutUpdate, isEmpty);

      final unverifiedUpdate = plugin.itemUpdates.stream.first;
      authRepository.emitUser(_FakeUser(false));
      expect(await unverifiedUpdate, isEmpty);
    },
  );
}
