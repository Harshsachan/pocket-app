import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_sizes.dart';

/// An image loaded from a URL.
///
/// Shows a tinted box while loading and a tinted box with an icon if it
/// fails, so layouts never jump. Decoded at display size ([width] or the
/// screen width) to keep memory low in lists and galleries.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final displayWidth = width ?? MediaQuery.sizeOf(context).width;
    final decodeWidth = (displayWidth * MediaQuery.devicePixelRatioOf(context))
        .round();

    return SizedBox(
      width: width,
      height: height,
      child: Image.network(
        url,
        fit: fit,
        cacheWidth: decodeWidth,
        // Nearby text already describes the product.
        excludeFromSemantics: true,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : const _Placeholder(),
        errorBuilder: (context, error, stackTrace) =>
            const _Placeholder(isError: true),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({this.isError = false});

  final bool isError;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ColoredBox(
      color: colors.surfaceVariant,
      child: isError
          ? Center(
              child: Icon(
                Icons.broken_image_outlined,
                size: AppSizes.iconLg,
                color: colors.textSecondary,
              ),
            )
          : const SizedBox.expand(),
    );
  }
}
