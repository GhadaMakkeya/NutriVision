import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/cach_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._cache) : super(ThemeMode.system);

  static const _themeKey = 'nutrivision.themeMode';
  final CachHelper _cache;

  Future<void> loadTheme() async {
    final savedMode = await _cache.getString(_themeKey);
    if (savedMode.isEmpty) return;
    emit(
      ThemeMode.values.firstWhere(
        (mode) => mode.name == savedMode,
        orElse: () => ThemeMode.system,
      ),
    );
  }

  Future<void> updateTheme(ThemeMode mode) async {
    await _cache.setData(_themeKey, mode.name);
    emit(mode);
  }
}
