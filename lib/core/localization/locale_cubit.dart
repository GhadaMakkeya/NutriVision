import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nutrivision/core/utils/app_logger.dart';
import 'package:nutrivision/core/utils/cach_helper.dart';

class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit(this._cache) : super(null);

  static const preferenceKey = 'app_locale';
  static const supportedLanguageCodes = {'en', 'ar'};

  final CachHelper _cache;

  Future<void> loadLocale() async {
    try {
      final savedLanguageCode = await _cache.getString(preferenceKey);
      if (supportedLanguageCodes.contains(savedLanguageCode)) {
        emit(Locale(savedLanguageCode));
      }
    } on Exception catch (error) {
      AppLogger.log('Could not load saved locale: $error');
    }
  }

  Future<void> setLocale(Locale locale) async {
    final languageCode = locale.languageCode;
    if (!supportedLanguageCodes.contains(languageCode)) return;

    emit(Locale(languageCode));
    try {
      await _cache.setData(preferenceKey, languageCode);
    } on Exception catch (error) {
      AppLogger.log('Could not save locale: $error');
    }
  }
}
