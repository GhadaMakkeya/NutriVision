import 'dart:convert';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/core/theme/theme_data/light_theme_data.dart';
import 'package:nutrivision/core/utils/app_validator.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';
import 'package:nutrivision/features/auth/data/repos/auth_repository.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/views/forget_password_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/login_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/signup_screen.dart';
import 'package:nutrivision/features/auth/presentation/views/verify_email_screen.dart';
import 'package:nutrivision/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:nutrivision/features/splash/presentation/view/splash_screen.dart';
import 'package:nutrivision/features/test_screen.dart';
import 'package:nutrivision/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('locale selection persists and restores', () async {
    final firstCubit = LocaleCubit(CachHelper());
    await firstCubit.loadLocale();
    expect(firstCubit.state, isNull);

    await firstCubit.setLocale(const Locale('ar'));
    expect(firstCubit.state, const Locale('ar'));
    await firstCubit.close();

    final restoredCubit = LocaleCubit(CachHelper());
    await restoredCubit.loadLocale();
    expect(restoredCubit.state, const Locale('ar'));
    await restoredCubit.close();
  });

  test('unsupported saved locale does not override device locale', () async {
    SharedPreferences.setMockInitialValues({LocaleCubit.preferenceKey: 'fr'});
    final cubit = LocaleCubit(CachHelper());

    await cubit.loadLocale();
    expect(cubit.state, isNull);
    await cubit.setLocale(const Locale('fr'));
    expect(cubit.state, isNull);
    await cubit.close();
  });

  test('English and Arabic ARB catalogs have matching keys', () async {
    final english = jsonDecode(
      await File('lib/l10n/intl_en.arb').readAsString(encoding: utf8),
    ) as Map<String, dynamic>;
    final arabic = jsonDecode(
      await File('lib/l10n/intl_ar.arb').readAsString(encoding: utf8),
    ) as Map<String, dynamic>;

    expect(arabic.keys.toSet(), english.keys.toSet());
  });

  test('all failure codes have English and Arabic messages', () async {
    final english = await S.delegate.load(const Locale('en'));
    final arabic = await S.delegate.load(const Locale('ar'));

    for (final code in FailureCode.values) {
      final englishMessage = code.localizedMessage(english);
      final arabicMessage = code.localizedMessage(arabic);
      expect(englishMessage, isNotEmpty, reason: code.name);
      expect(arabicMessage, isNotEmpty, reason: code.name);
      expect(
        arabicMessage.runes.any((rune) => rune >= 0x0600 && rune <= 0x06FF),
        isTrue,
        reason: '${code.name} should resolve to Arabic copy',
      );
    }
  });

  test(
    'form validation returns localized messages and Arabic names pass',
    () async {
      final english = await S.delegate.load(const Locale('en'));
      final arabic = await S.delegate.load(const Locale('ar'));

      expect(
        AppValidator.validate(
          value: '',
          type: ValidationType.email,
          strings: arabic,
        ),
        arabic.validationRequired,
      );
      expect(
        AppValidator.validate(
          value: '123456',
          type: ValidationType.password,
          min: 7,
          strings: arabic,
        ),
        arabic.validationMinLength(7),
      );
      expect(
        AppValidator.validate(
          value: '123456789012345678901',
          type: ValidationType.password,
          max: 20,
          strings: arabic,
        ),
        arabic.validationMaxLength(20),
      );
      expect(
        AppValidator.validate(
          value: 'not-an-email',
          type: ValidationType.email,
          strings: english,
        ),
        english.validationInvalidEmail,
      );
      expect(
        AppValidator.validate(
          value: 'فاطمة',
          type: ValidationType.fullname,
          strings: arabic,
        ),
        isNull,
      );
    },
  );

  testWidgets('all current screens render in English and Arabic', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final localeCubit = LocaleCubit(CachHelper());
    final authCubit = AuthCubit(_FakeAuthRepository());
    addTearDown(localeCubit.close);
    addTearDown(authCubit.close);

    final screens = <_ScreenCase>[
      _ScreenCase(
        name: 'splash',
        create: () => const SplashScreen(),
        expected: (strings) => strings.splashTagline,
      ),
      _ScreenCase(
        name: 'onboarding',
        create: () => OnboardingScreen(onComplete: () async {}),
        expected: (strings) => strings.onboardingOneTitle,
      ),
      _ScreenCase(
        name: 'login',
        create: LoginScreen.new,
        expected: (strings) => strings.welcomeBack,
      ),
      _ScreenCase(
        name: 'signup',
        create: SignupScreen.new,
        expected: (strings) => strings.createAccount,
      ),
      _ScreenCase(
        name: 'forgot password',
        create: ForgetPasswordScreen.new,
        expected: (strings) => strings.forgotPasswordTitle,
      ),
      _ScreenCase(
        name: 'verify email',
        create: VerifyEmailScreen.new,
        expected: (strings) => strings.verifyEmailTitle,
      ),
      _ScreenCase(
        name: 'test screen',
        create: TestScreen.new,
        expected: (strings) => strings.testScreenTitle,
      ),
    ];

    for (final locale in const [Locale('en'), Locale('ar')]) {
      await localeCubit.setLocale(locale);
      final strings = await S.delegate.load(locale);

      for (final screen in screens) {
        await tester.pumpWidget(
          _localizedApp(
            localeCubit: localeCubit,
            authCubit: authCubit,
            home: screen.create(),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text(screen.expected(strings)),
          findsWidgets,
          reason:
              '${screen.name} should be localized for ${locale.languageCode}',
        );
        expect(
          tester.takeException(),
          isNull,
          reason:
              '${screen.name} should not overflow in ${locale.languageCode}',
        );
      }
    }
  });

  testWidgets('language switch updates copy and text direction', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final localeCubit = LocaleCubit(CachHelper());
    await localeCubit.setLocale(const Locale('en'));
    final authCubit = AuthCubit(_FakeAuthRepository());
    addTearDown(localeCubit.close);
    addTearDown(authCubit.close);

    await tester.pumpWidget(
      _localizedApp(
        localeCubit: localeCubit,
        authCubit: authCubit,
        home: OnboardingScreen(onComplete: () async {}),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Skip'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    expect(find.text('تخطي'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('تخطي'))),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });
}

Widget _localizedApp({
  required LocaleCubit localeCubit,
  required AuthCubit authCubit,
  required Widget home,
}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider<LocaleCubit>.value(value: localeCubit),
      BlocProvider<AuthCubit>.value(value: authCubit),
    ],
    child: BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, locale) => ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) => MaterialApp(
          locale: locale,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: getLightTheme(),
          home: home,
        ),
      ),
    ),
  );
}

class _ScreenCase {
  const _ScreenCase({
    required this.name,
    required this.create,
    required this.expected,
  });

  final String name;
  final Widget Function() create;
  final String Function(S strings) expected;
}

class _FakeAuthRepository implements AuthRepository {
  @override
  User? get currentUser => null;

  @override
  Stream<User?> get authStateChanges => const Stream.empty();

  @override
  Stream<User?> get userChanges => const Stream.empty();

  @override
  Future<AppResult<UserCredential>> login({
    required String email,
    required String password,
  }) => throw UnimplementedError();

  @override
  Future<AppResult<UserCredential>> register({
    required String email,
    required String password,
    String? displayName,
  }) => throw UnimplementedError();

  @override
  Future<AppResult<UserCredential>> signInWithGoogle() =>
      throw UnimplementedError();

  @override
  Future<AppResult<void>> logout() => throw UnimplementedError();

  @override
  Future<AppResult<void>> sendResetPassword({required String email}) =>
      throw UnimplementedError();

  @override
  Future<AppResult<void>> verifyEmail() => throw UnimplementedError();

  @override
  Future<AppResult<User?>> reloadUser() => throw UnimplementedError();

  @override
  Future<AppResult<void>> deleteAccount() => throw UnimplementedError();
}
