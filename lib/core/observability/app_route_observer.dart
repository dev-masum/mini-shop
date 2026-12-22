import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import 'analytics_tracker.dart';
import 'app_logger.dart';

@lazySingleton
class AppRouteObserver extends NavigatorObserver {
  AppRouteObserver(this._logger, this._analytics);

  final AppLogger _logger;
  final AnalyticsTracker _analytics;
  static const _tag = 'ROUTER';

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    final name = _routeName(route);
    _logger.info(
      _tag,
      'didPush: ${_routeName(previousRoute)} -> $name',
    );
    if (name != 'unnamed') {
      _analytics.trackScreenView(name);
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _logger.debug(
      _tag,
      'didPop: ${_routeName(route)} -> ${_routeName(previousRoute)}',
    );
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    final name = _routeName(newRoute);
    _logger.info(
      _tag,
      'didReplace: ${_routeName(oldRoute)} -> $name',
    );
    if (name != 'unnamed') {
      _analytics.trackScreenView(name);
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _logger.debug(
      _tag,
      'didRemove: ${_routeName(route)} (top: ${_routeName(previousRoute)})',
    );
  }

  String _routeName(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name != null && name.isNotEmpty) return name;
    return 'unnamed';
  }
}

