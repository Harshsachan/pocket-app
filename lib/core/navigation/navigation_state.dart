import 'package:equatable/equatable.dart';

import 'app_routes.dart';

/// The stack of open screens, bottom first. This is the single source of
/// truth for navigation. It is immutable and never empty.
final class NavigationState extends Equatable {
  NavigationState({required List<AppRoute> stack})
    : assert(stack.isNotEmpty, 'The navigation stack must never be empty.'),
      stack = List.unmodifiable(stack);

  /// The app always starts on Home.
  const NavigationState.initial() : stack = const [HomeRoute()];

  final List<AppRoute> stack;

  /// The screen currently shown.
  AppRoute get current => stack.last;

  /// Whether there is a screen to go back to.
  bool get canPop => stack.length > 1;

  NavigationState copyWith({List<AppRoute>? stack}) {
    return NavigationState(stack: stack ?? this.stack);
  }

  @override
  List<Object?> get props => [stack];
}
