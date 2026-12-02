import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context_x.dart';
import '../../tokens/app_sizes.dart';
import 'app_icon_button.dart';

/// The app's text input.
///
/// The caller owns [controller] and [focusNode] and must dispose them.
/// This widget never creates or disposes either.
///
/// The only internal state is whether a password is currently hidden,
/// which is purely visual.
///
/// For password fields, [showPasswordLabel] and [hidePasswordLabel] are
/// required: they label the show/hide toggle for screen readers.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.errorText,
    this.prefixIcon,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.isPassword = false,
    this.showPasswordLabel,
    this.hidePasswordLabel,
  }) : assert(
         !isPassword ||
             (showPasswordLabel != null && hidePasswordLabel != null),
         'Password fields need showPasswordLabel and hidePasswordLabel.',
       );

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;

  /// Shown under the field and turns the border red when not null.
  final String? errorText;

  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final bool isPassword;
  final String? showPasswordLabel;
  final String? hidePasswordLabel;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.isPassword;
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPassword != widget.isPassword) {
      _isObscured = widget.isPassword;
    }
  }

  void _toggleObscured() => setState(() => _isObscured = !_isObscured);

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.isPassword;

    return TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      style: context.textTheme.bodyLarge,
      keyboardType: isPassword
          ? TextInputType.visiblePassword
          : widget.keyboardType,
      textInputAction: widget.textInputAction,
      obscureText: _isObscured,
      enableSuggestions: !isPassword,
      autocorrect: !isPassword,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        errorText: widget.errorText,
        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(widget.prefixIcon, size: AppSizes.iconMd),
        suffixIcon: isPassword ? _passwordToggle() : null,
      ),
    );
  }

  Widget _passwordToggle() {
    return AppIconButton(
      icon: _isObscured
          ? Icons.visibility_outlined
          : Icons.visibility_off_outlined,
      semanticLabel: _isObscured
          ? widget.showPasswordLabel!
          : widget.hidePasswordLabel!,
      onPressed: widget.enabled ? _toggleObscured : null,
    );
  }
}
