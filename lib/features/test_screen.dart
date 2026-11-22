import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/utils/app_snackbar.dart';
import 'package:nutrivision/core/localization/failure_localization.dart';
import 'package:nutrivision/core/localization/language_switcher.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nutrivision/features/auth/presentation/cubit/auth_state.dart';
import 'package:nutrivision/generated/l10n.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          current is AuthFailure && current.action == AuthAction.logout,
      listener: (context, state) {
        if (state case AuthFailure(:final failure)) {
          AppSnackBar.showError(
            context,
            failure.code.localizedMessage(S.of(context)),
          );
        }
      },
      builder: (context, state) {
        final user = context.read<AuthCubit>().currentUser;
        final isLoggingOut =
            state is AuthLoading && state.action == AuthAction.logout;

        final strings = S.of(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(strings.testScreenTitle),
            actions: const [LanguageSwitcher()],
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(strings.signedInAs(user?.email ?? strings.unknownUser)),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: state is AuthLoading
                        ? null
                        : () => context.read<AuthCubit>().logout(),
                    icon: isLoggingOut
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.logout),
                    label: Text(strings.logout),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
