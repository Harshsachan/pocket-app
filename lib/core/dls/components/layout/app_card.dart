import 'package:material_ui/material_ui.dart';

import '../../tokens/app_spacing.dart';

/// A surface for grouping related content, e.g. a product or an order.
///
/// Colour, shadow and corner radius come from the card theme.
/// When [onTap] is set, the whole card is tappable: the ripple is clipped
/// to the rounded corners and screen readers announce it as a button.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
  });

  final Widget child;

  /// Space between the card's edge and [child]. Defaults to [AppSpacing.lg].
  final EdgeInsetsGeometry padding;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);

    // The button flag must sit inside the Card: Card creates its own
    // semantics node, so a flag placed outside it lands on a different node.
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Semantics(
        button: onTap != null,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}
