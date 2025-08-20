import 'package:flutter/material.dart';

class InputTextareaField extends StatefulWidget {
  final Function(String value)? onChanged;
  final Widget prefixIcon;
  final String hint;
  final int? maxLength;
  const InputTextareaField({
    super.key,
    this.hint = "",
    this.prefixIcon = const SizedBox(),
    this.onChanged,
    this.maxLength,
  });

  @override
  State<InputTextareaField> createState() => _InputTextareaFieldState();
}

class _InputTextareaFieldState extends State<InputTextareaField> {
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      controller: _scrollController,
      thumbVisibility: true,
      crossAxisMargin: 10,
      padding: const EdgeInsets.only(top: 16),
      radius: const Radius.circular(50),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: widget.prefixIcon,
          ),
          TextField(
            scrollController: _scrollController,
            onChanged: widget.onChanged,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: const TextStyle(color: Colors.grey),
              contentPadding: const EdgeInsets.all(15).copyWith(left: 50),
              focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              errorBorder: const OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20))),
              counter: const SizedBox(),
            ),
            maxLength: widget.maxLength,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
