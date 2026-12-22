import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'analytics_tracker.dart';
import 'app_logger.dart';

@lazySingleton
class AppBlocObserver extends BlocObserver {
  AppBlocObserver(this._logger, this._analytics);

  final AppLogger _logger;
  final AnalyticsTracker _analytics;
  static const _tag = 'BLOC';

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    _logger.debug(_tag, 'onCreate: ${bloc.runtimeType}');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    _logger.debug(_tag, 'onEvent: ${bloc.runtimeType} <- $event');
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
    _logger.info(
      _tag,
      'onTransition: ${bloc.runtimeType} | event=${transition.event.runtimeType}',
    );
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    if (bloc is! Bloc) {
      _logger.debug(
        _tag,
        'onChange: ${bloc.runtimeType} | '
        '${change.currentState.runtimeType} -> ${change.nextState.runtimeType}',
      );
    }
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _logger.error(
      _tag,
      'onError: ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
    _analytics.trackError(
      error,
      stackTrace,
      reason: 'Uncaught Bloc error in ${bloc.runtimeType}',
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    _logger.debug(_tag, 'onClose: ${bloc.runtimeType}');
    super.onClose(bloc);
  }
}

