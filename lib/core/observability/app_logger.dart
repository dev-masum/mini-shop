import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

enum LogLevel { debug, info, warning, error }

/// Abstraction for structured logging so sinks (console, file, Crashlytics,
/// Sentry, etc.) can be swapped or composed via DI without changing features.
abstract interface class AppLogger {
  void debug(String tag, String message, {Object? data});
  void info(String tag, String message, {Object? data});
  void warning(
    String tag,
    String message, {
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  });
  void error(
    String tag,
    String message, {
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  });
}

@LazySingleton(as: AppLogger)
class ConsoleAppLogger implements AppLogger {
  const ConsoleAppLogger();

  void _emit(
    LogLevel level,
    String tag,
    String message, {
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;

    final levelName = level.name.toUpperCase();
    final buffer = StringBuffer('[$levelName][$tag] $message');
    if (data != null) {
      buffer.write(' | data=$data');
    }

    developer.log(
      buffer.toString(),
      name: 'mini_shop.$tag',
      level: switch (level) {
        LogLevel.debug => 500,
        LogLevel.info => 800,
        LogLevel.warning => 900,
        LogLevel.error => 1000,
      },
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  void debug(String tag, String message, {Object? data}) =>
      _emit(LogLevel.debug, tag, message, data: data);

  @override
  void info(String tag, String message, {Object? data}) =>
      _emit(LogLevel.info, tag, message, data: data);

  @override
  void warning(
    String tag,
    String message, {
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _emit(
        LogLevel.warning,
        tag,
        message,
        data: data,
        error: error,
        stackTrace: stackTrace,
      );

  @override
  void error(
    String tag,
    String message, {
    Object? data,
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _emit(
        LogLevel.error,
        tag,
        message,
        data: data,
        error: error,
        stackTrace: stackTrace,
      );
}

