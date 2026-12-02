import 'package:material_ui/material_ui.dart';

import '../../tokens/app_sizes.dart';

/// The app's top bar. Use as `Scaffold(appBar: AppAppBar(...))`.
///
/// Flutter's automatic back button appears whenever the current screen
/// can go back. Colours, height and title style come from the app bar
/// theme.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({super.key, required this.title, this.actions});

  final String title;

  /// Trailing widgets, usually `AppIconButton`s.
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(AppSizes.appBarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
      actions: actions,
    );
  }
}
