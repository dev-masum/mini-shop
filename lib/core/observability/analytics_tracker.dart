import 'package:injectable/injectable.dart';

import 'app_logger.dart';

/// Abstraction for product analytics & error reporting.
///
/// Today backed by [ConsoleAnalyticsTracker]. To add Firebase Analytics,
/// Sentry, Crashlytics, or Mixpanel later, implement this interface and
/// compose them using [CompositeAnalyticsTracker] in DI.
abstract interface class AnalyticsTracker {
  void trackScreenView(
    String screenName, {
    Map<String, Object?>? parameters,
  });

  void trackEvent(
    String name, {
    Map<String, Object?>? parameters,
  });

  void trackError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    Map<String, Object?>? context,
  });
}

@LazySingleton(as: AnalyticsTracker)
class ConsoleAnalyticsTracker implements AnalyticsTracker {
  ConsoleAnalyticsTracker(this._logger);

  final AppLogger _logger;
  static const _tag = 'ANALYTICS';

  @override
  void trackScreenView(
    String screenName, {
    Map<String, Object?>? parameters,
  }) {
    _logger.info(
      _tag,
      'screen_view -> $screenName',
      data: parameters,
    );
  }

  @override
  void trackEvent(
    String name, {
    Map<String, Object?>? parameters,
  }) {
    _logger.info(
      _tag,
      'event -> $name',
      data: parameters,
    );
  }

  @override
  void trackError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    Map<String, Object?>? context,
  }) {
    _logger.error(
      _tag,
      'error_reported${reason != null ? ' ($reason)' : ''}',
      data: context,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

/// Fans analytics events out to multiple providers (e.g., Console + Firebase).
class CompositeAnalyticsTracker implements AnalyticsTracker {
  CompositeAnalyticsTracker(this._trackers);

  final List<AnalyticsTracker> _trackers;

  @override
  void trackScreenView(
    String screenName, {
    Map<String, Object?>? parameters,
  }) {
    for (final tracker in _trackers) {
      tracker.trackScreenView(screenName, parameters: parameters);
    }
  }

  @override
  void trackEvent(
    String name, {
    Map<String, Object?>? parameters,
  }) {
    for (final tracker in _trackers) {
      tracker.trackEvent(name, parameters: parameters);
    }
  }

  @override
  void trackError(
    Object error,
    StackTrace? stackTrace, {
    String? reason,
    Map<String, Object?>? context,
  }) {
    for (final tracker in _trackers) {
      tracker.trackError(
        error,
        stackTrace,
        reason: reason,
        context: context,
      );
    }
  }
}

