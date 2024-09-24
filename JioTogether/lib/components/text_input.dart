import 'package:flutter/material.dart';

class TextInput extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? maxLength;
  final bool togglePassword;
  final FocusNode? focusNode;
  final String hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final EdgeInsets padding;
  final void Function()? toggle;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final bool? enabled;
  final bool hideCounterText;

  const TextInput({
    super.key,
    required this.controller,
    required this.validator,
    required this.hintText,
    this.onChanged,
    this.textInputAction,
    this.toggle,
    this.togglePassword = false,
    this.enabled = true,
    this.focusNode,
    this.padding = const EdgeInsets.only(bottom: 8.0),
    this.maxLines = 1,
    this.obscureText = false,
    this.maxLength,
    this.keyboardType = TextInputType.text,
    this.hideCounterText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: TextFormField(
        onChanged: onChanged,
        textInputAction: textInputAction,
        enabled: enabled,
        enableSuggestions: false,
        autocorrect: false,
        focusNode: focusNode,
        controller: controller,
        validator: validator,
        obscureText: obscureText,
        cursorColor: Theme.of(context).colorScheme.onPrimary,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
        maxLines: maxLines,
        maxLength: maxLength,
        keyboardType: maxLines == 1 ? keyboardType : TextInputType.multiline,
        decoration: InputDecoration(
          counterStyle: hideCounterText ? const TextStyle(fontSize: 0) : null,
          hintStyle: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: const Color(0xFFAEAEAE)),
          fillColor: enabled == true
              ? const Color(0xFFFFFFFF)
              : const Color(0xFFD1D1D1),
          filled: true,
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              width: 0,
              style: BorderStyle.none,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: Colors.red,
              width: 0,
            ),
          ),
          suffixIcon: togglePassword
              ? Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: InkWell(
                    onTap: toggle,
                    child: Icon(
                      obscureText ? Icons.visibility : Icons.visibility_off,
                      size: 28.0,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
