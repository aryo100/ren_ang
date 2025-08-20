import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/general/widget/input/input_pin.dart';
import 'package:ren_ang/router/path.dart';

class PinScreen extends StatelessWidget {
  const PinScreen({super.key});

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
            const Text('Pin',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Input your pin number to sign in',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 52),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    InputPin(
                      pinController: TextEditingController(),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => context.push(Paths.home),
                      child: const Text("Create account",
                          style: TextStyle(
                            color: ColorPallete.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          )),
                    )
                  ],
                ),
              ],
            )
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
          onPressed: () => context.push(Paths.pin),
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPallete.primary,
          ),
          child: const Text(
            "Login",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
