import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_routes.dart';
import 'navigation_state.dart';

/// The only thing in the app that opens or closes screens.
///
/// Screens call it with `context.read<NavigationCubit>().push(...)`.
/// `AppRouterDelegate` listens to it and rebuilds the Navigator.
class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(const NavigationState.initial());

  /// Opens [route] on top of the current screen.
  ///
  /// Ignored when [route] is already on top, so a double-tap doesn't open
  /// the same screen twice.
  void push(AppRoute route) {
    if (state.current == route) return;
    emit(state.copyWith(stack: [...state.stack, route]));
  }

  /// Closes the current screen. Does nothing on the first screen.
  void pop() {
    if (!state.canPop) return;
    emit(state.copyWith(stack: state.stack.sublist(0, state.stack.length - 1)));
  }
}
