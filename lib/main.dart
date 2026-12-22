import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'core/di/injection.dart';
import 'core/observability/analytics_tracker.dart';
import 'core/observability/app_bloc_observer.dart';
import 'core/observability/app_logger.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  final logger = sl<AppLogger>();
  final analytics = sl<AnalyticsTracker>();

  Bloc.observer = sl<AppBlocObserver>();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    logger.error(
      'FLUTTER',
      details.exceptionAsString(),
      error: details.exception,
      stackTrace: details.stack,
    );
    analytics.trackError(
      details.exception,
      details.stack,
      reason: 'FlutterError.onError',
    );
  };

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    logger.error(
      'PLATFORM',
      'Uncaught async error',
      error: error,
      stackTrace: stackTrace,
    );
    analytics.trackError(
      error,
      stackTrace,
      reason: 'PlatformDispatcher.onError',
    );
    return true;
  };

  await sl<CartCubit>().loadCart();

  runApp(const MiniShopApp());
}
