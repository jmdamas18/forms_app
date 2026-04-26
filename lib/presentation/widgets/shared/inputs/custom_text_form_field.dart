import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final Icon? icon;
  final bool obscureText;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CustomTextFormField({super.key, this.label, this.hint, this.errorText, this.icon, this.obscureText = false, this.onChanged, this.validator});

  static OutlineInputBorder _baseBorder(ColorScheme colors, Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: color),
  );

  static WidgetStateTextStyle _resolveTextStyle(TextTheme texts, ColorScheme colors) => WidgetStateTextStyle.resolveWith(
    (states) => switch (states) {
      _ when states.contains(WidgetState.error) => texts.bodyMedium!.copyWith(color: colors.error),
      _ when states.contains(WidgetState.focused) => texts.bodyMedium!.copyWith(color: colors.primary),
      _ => texts.bodyMedium!.copyWith(color: colors.secondary),
    },
  );

  static Color _resolveColor(Set<WidgetState> states, ColorScheme colors) => switch (states) {
    _ when states.contains(WidgetState.error) => colors.error,
    _ when states.contains(WidgetState.focused) => colors.primary,
    _ => colors.secondary,
  };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final texts = Theme.of(context).textTheme;
    final base = _baseBorder(colors, colors.secondary);
    final textStyle = _resolveTextStyle(texts, colors);

    return TextFormField(
      onChanged: onChanged,
      validator: validator,
      obscureText: obscureText,
      decoration: InputDecoration(
        enabledBorder: base,
        focusedBorder: base.copyWith(borderSide: BorderSide(color: colors.primary)),
        errorBorder: base.copyWith(borderSide: BorderSide(color: colors.error)),
        focusedErrorBorder: base.copyWith(borderSide: BorderSide(color: colors.error)),

        isDense: true,
        labelText: label,
        hintText: hint,
        errorText: errorText,
        prefixIcon: icon != null ? Icon(icon!.icon) : null,
        prefixIconColor: WidgetStateColor.resolveWith((states) => _resolveColor(states, colors)),
        labelStyle: textStyle,
        floatingLabelStyle: textStyle,
        hintStyle: textStyle,
        errorStyle: texts.bodyMedium?.copyWith(color: colors.error),
      ),
    );
  }
}
