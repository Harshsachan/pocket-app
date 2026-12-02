import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_strings.dart';
import '../core/di/injection.dart';
import '../core/dls/dls.dart';
import '../core/navigation/app_router.dart';
import '../core/navigation/navigation_cubit.dart';
import '../features/cart/presentation/bloc/cart_cubit.dart';

/// The root widget: theme, navigation and app-wide providers.
///
/// The router delegate and back-button dispatcher are created once in
/// [State.initState], so rebuilds never reset the screen stack. The
/// delegate is disposed here; the [NavigationCubit] is owned and closed by
/// DI, so it is provided with `BlocProvider.value`.
class PocketApp extends StatefulWidget {
  const PocketApp({super.key});

  @override
  State<PocketApp> createState() => _PocketAppState();
}

class _PocketAppState extends State<PocketApp> {
  late final NavigationCubit _navigationCubit;
  late final CartCubit _cartCubit;
  late final AppRouterDelegate _routerDelegate;
  late final RootBackButtonDispatcher _backButtonDispatcher;

  @override
  void initState() {
    super.initState();
    _navigationCubit = getIt<NavigationCubit>();
    _cartCubit = getIt<CartCubit>();
    _routerDelegate = AppRouterDelegate(_navigationCubit);
    _backButtonDispatcher = RootBackButtonDispatcher();
  }

  @override
  void dispose() {
    _routerDelegate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>.value(value: _navigationCubit),
        BlocProvider<CartCubit>.value(value: _cartCubit),
      ],
      child: MaterialApp.router(
        title: AppStrings.appName,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: AppTheme.mode,
        routerDelegate: _routerDelegate,
        backButtonDispatcher: _backButtonDispatcher,
      ),
    );
  }
}
