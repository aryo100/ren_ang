import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/masked_input_formatter.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/input/input_text_field.dart';
import 'package:ren_ang/router/path.dart';

class ChangeUserScreen extends StatelessWidget {
  const ChangeUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Edit Account',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('make sure your data is correct',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 24),
            InputTextField(
              onChanged: (value) {},
              hint: "Your Name",
              prefixIcon: const Icon(Icons.person),
            ),
            const SizedBox(height: 16),
            InputTextField(
              onChanged: (value) {},
              hint: "Email",
              prefixIcon: const Icon(Icons.email),
            ),
            const SizedBox(height: 16),
            InputTextField(
              onChanged: (value) {},
              formatters: [MaskedInputFormatter("####-####-####")],
              hint: "Phone Number",
              prefixIcon: const Icon(Icons.phone),
              maxLength: 14,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
        ).copyWith(
          bottom: MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: ElevatedButton(
          onPressed: () => context.go(Paths.home),
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPallete.primary,
          ),
          child: const Text(
            "Update",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
