import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:ren_ang/features/promo/domain/models/promo_model.dart';
import 'package:ren_ang/features/promo/presentation/widget/promo_image_widget.dart';
import 'package:ren_ang/general/color.dart';
import 'package:ren_ang/router/path.dart';

class PromoDetailScreen extends StatelessWidget {
  final PromoModel promo;

  const PromoDetailScreen({
    super.key,
    required this.promo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        promo.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: ColorPallete.primary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: ColorPallete.secondary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${promo.discountPercentage.toInt()}%',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  promo.imageUrl.isNotEmpty
                      ? PromoImageWidget(
                          imageUrl: promo.imageUrl,
                          width: 100,
                          height: 100,
                        )
                      : Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: ColorPallete.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.local_offer_rounded,
                            size: 48,
                            color: Colors.white,
                          ),
                        ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                promo.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),
              // Promo Code
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Code Promo',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        promo.promoCode,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => Clipboard.setData(
                            ClipboardData(text: promo.promoCode)),
                        child: const Icon(
                          Icons.copy,
                          color: Colors.grey,
                          size: 24,
                        ),
                      )
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Valid Until
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Valid Until',
                    style: TextStyle(
                      fontSize: 16,
                      color: ColorPallete.secondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    promo.validUntil,
                    style: const TextStyle(
                      fontSize: 16,
                      color: ColorPallete.secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Applicable Services
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Applicable Services',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    promo.applicableServices.join(', '),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Terms & Conditions
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    promo.termsAndConditions,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
            ],
          ),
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
          onPressed: () {
            context.push(Paths.addBooking);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPallete.primary,
          ),
          child: const Text(
            "Book Now",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
