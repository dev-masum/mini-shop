import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import '../observability/analytics_tracker.dart';
import '../observability/app_logger.dart';

@lazySingleton
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(
    this._prefs,
    this._logger,
    this._analytics,
  ) : super(_loadInitialTheme(_prefs));

  final SharedPreferences _prefs;
  final AppLogger _logger;
  final AnalyticsTracker _analytics;

  static ThemeMode _loadInitialTheme(SharedPreferences prefs) {
    final stored = prefs.getString(AppConstants.themeStorageKey);
    return switch (stored) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.light,
    };
  }

  Future<void> toggleTheme() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(next);
    try {
      await _prefs.setString(AppConstants.themeStorageKey, next.name);
      _analytics.trackEvent('theme_changed', parameters: {'mode': next.name});
    } catch (e, st) {
      _logger.warning(
        'THEME',
        'Failed to persist theme mode',
        error: e,
        stackTrace: st,
      );
    }
  }
}

