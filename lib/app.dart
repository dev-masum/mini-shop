import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/cart/presentation/cubit/cart_state.dart';

class MiniShopApp extends StatelessWidget {
  const MiniShopApp({super.key});

  static final GlobalKey<ScaffoldMessengerState> _messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>.value(value: sl<CartCubit>()),
        BlocProvider<ThemeCubit>.value(value: sl<ThemeCubit>()),
      ],
      child: BlocListener<CartCubit, CartState>(
        listenWhen: (prev, curr) =>
            curr.error != null && prev.errorVersion != curr.errorVersion,
        listener: (context, state) {
          _messengerKey.currentState
            ?..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.error!.message),
                duration: const Duration(seconds: 3),
                persist: false,
              ),
            );
        },
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'Mini Shop',
              debugShowCheckedModeBanner: false,
              scaffoldMessengerKey: _messengerKey,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              routerConfig: sl<GoRouter>(),
            );
          },
        ),
      ),
    );
  }
}
