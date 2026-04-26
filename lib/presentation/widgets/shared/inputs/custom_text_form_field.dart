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

  @override
  Widget build(BuildContext context) {
    final colorsStyles = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: colorsStyles.secondary),
    );

    return TextFormField(
      onChanged: (value) {
        if (onChanged != null) onChanged!(value);
      },
      validator: (value) {
        if (validator != null) return validator!(value);

        if (value == null || value.isEmpty || value.trim().isEmpty) return 'Field is required';
        return null;
      },
      obscureText: obscureText,
      decoration: InputDecoration(
        enabledBorder: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: colorsStyles.primary)),
        errorBorder: border.copyWith(borderSide: BorderSide(color: colorsStyles.error)),
        focusedErrorBorder: border.copyWith(borderSide: BorderSide(color: colorsStyles.error)),
        focusColor: colorsStyles.primary,

        isDense: true,
        label: label != null ? Text(label!, style: textStyles.bodyMedium?.copyWith(color: colorsStyles.secondary)) : null,
        hint: hint != null ? Text(hint!, style: textStyles.bodyMedium?.copyWith(color: colorsStyles.secondary)) : null,
        error: errorText != null ? Text(errorText!, style: textStyles.bodyMedium?.copyWith(color: colorsStyles.error)) : null,
        prefixIcon: icon != null ? Icon(icon!.icon, color: colorsStyles.secondary) : null,
      ),
    );
  }
}
