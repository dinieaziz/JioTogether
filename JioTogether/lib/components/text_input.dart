import 'package:flutter/material.dart';

class TextInput extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? maxLength;
  final FocusNode? focusNode;
  final String hintText;
  final TextInputType keyboardType;
  final bool obscureText;
  final EdgeInsets padding;

  const TextInput({
    super.key,
    required this.controller,
    required this.validator,
    required this.hintText,
    this.focusNode,
    this.padding = const EdgeInsets.only(bottom: 8.0),
    this.maxLines = 1,
    this.obscureText = false,
    this.maxLength,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: TextFormField(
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
          counterText: '',
          counterStyle: const TextStyle(fontSize: 0),
          hintStyle: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: const Color(0xFFAEAEAE)),
          fillColor: const Color(0xFFFFFFFF),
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
        ),
      ),
    );
  }
}
