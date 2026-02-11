import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:helpers/helpers.dart';
import 'package:layout/layout.dart';

class AppFormField extends StatelessWidget {
  const AppFormField({
    required this.fieldKey,
    required this.focusNode,
    required this.validator,
    required this.hasFocus,
    required this.hintText,
    required this.controller,
    required this.icon,
    required this.hasError,
    this.textInputAction = TextInputAction.next,
    this.textInputType = TextInputType.text,
    this.obscureText = false,
    this.inputFormatters = const [],
    this.onTap,
    this.readOnly = false,
    super.key,
  });

  final GlobalKey<FormFieldState> fieldKey;
  final FocusNode focusNode;
  final String? Function(String?)? validator;
  final bool hasFocus;
  final String hintText;
  final TextEditingController controller;
  final String icon;
  final bool hasError;
  final TextInputAction textInputAction;
  final TextInputType textInputType;
  final bool obscureText;
  final List<TextInputFormatter> inputFormatters;
  final VoidCallback? onTap;
  final bool readOnly;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      key: fieldKey,
      focusNode: focusNode,
      validator: validator,
      controller: controller,
      textInputAction: textInputAction,
      keyboardType: textInputType,
      obscureText: obscureText,
      inputFormatters: inputFormatters,
      onTap: onTap,
      // style: const TextStyle(fontWeight: FontWeight.w600),
      style: hasFocus
          ? Theme.of(context).textTheme.displayMedium?.copyWith(color: context.colorScheme.primary)
          : Theme.of(context).textTheme.displayMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        prefixIcon: AnimatedBuilder(
          animation: Listenable.merge([controller, focusNode]),
          builder: (context, _) {
            return AppImage.asset(
              icon,
              color: hasError
                  ? context.colorScheme.error
                  : hasFocus
                      ? context.colorScheme.primary
                      : context.colorScheme.onSurfaceVariant,
            );
          },
        ),
        hintText: hintText,
      ),
    );
  }
}
