import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/localization/locale_cubit.dart';
import 'package:nutrivision/generated/l10n.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, selectedLocale) {
        final activeLanguageCode =
            selectedLocale?.languageCode ??
            Localizations.localeOf(context).languageCode;

        return PopupMenuButton<String>(
          tooltip: S.of(context).languageLabel,
          onSelected: (languageCode) {
            context.read<LocaleCubit>().setLocale(Locale(languageCode));
          },
          itemBuilder: (context) => [
            _menuItem(
              languageCode: 'en',
              label: S.of(context).languageEnglish,
              activeLanguageCode: activeLanguageCode,
            ),
            _menuItem(
              languageCode: 'ar',
              label: S.of(context).languageArabic,
              activeLanguageCode: activeLanguageCode,
            ),
          ],
          icon: const Icon(Icons.language),
        );
      },
    );
  }

  PopupMenuItem<String> _menuItem({
    required String languageCode,
    required String label,
    required String activeLanguageCode,
  }) {
    return PopupMenuItem<String>(
      value: languageCode,
      child: Row(
        children: [
          Expanded(child: Text(label)),
          if (languageCode == activeLanguageCode)
            const Icon(Icons.check, size: 18),
        ],
      ),
    );
  }
}
