import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputTextField extends StatelessWidget {
  final Function(String value)? onChanged;
  final Widget? prefixIcon;
  final String hint;
  final List<TextInputFormatter>? formatters;
  final int? maxLength;
  const InputTextField({
    super.key,
    this.hint = "",
    this.formatters,
    this.prefixIcon,
    this.onChanged,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: prefixIcon,
        contentPadding: const EdgeInsets.symmetric(horizontal: 25),
        focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.all(Radius.circular(50))),
        enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.all(Radius.circular(50))),
        errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.all(Radius.circular(50))),
        counter: const SizedBox(),
      ),
      inputFormatters: formatters,
      maxLength: maxLength,
      keyboardType: TextInputType.number,
    );
  }
}
