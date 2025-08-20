import 'package:flutter/material.dart';

class LabelBooking extends StatelessWidget {
  final String label;
  final String value;
  const LabelBooking({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                ),
              ),
              Expanded(
                // flex: 1,
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
          const Divider(
            height: 1,
          ),
        ],
      ),
    );
  }
}
