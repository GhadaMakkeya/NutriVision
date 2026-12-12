import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:nutrivision/core/di/service_locator.dart';
import 'package:nutrivision/core/routing/routes.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';

abstract final class GoogleSignInNavigation {
  static Future<void> openDestination(
    BuildContext context, {
    required bool isFirebaseNewUser,
  }) async {
    final userId = getIt<AuthRepository>().currentUser?.uid;
    if (userId == null) return;

    final firestore = getIt<FirestoreService>();
    if (isFirebaseNewUser) firestore.markInitialSetupPending(userId);
    final setupComplete = await firestore.hasCompletedInitialSetup(userId);

    if (!context.mounted) return;
    context.go(
      setupComplete
          ? Routes.mainNavScreen
          : Routes.firstTimeDietaryPreferencesScreen,
    );
  }
}
