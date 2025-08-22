import 'package:ren_ang/features/promo/domain/models/promo_model.dart';

class PromoDummyData {
  static List<PromoModel> getPromos() {
    return [
      PromoModel(
        id: '1',
        title: 'Weekend Special',
        description:
            'Enjoy special discounts for weekend pool reservations. Available for all pool types.',
        imageUrl: 'img/promo_weekend.jpg',
        discountPercentage: 25.0,
        validUntil: '31 December 2024',
        termsAndConditions:
            'Applicable for minimum 2 hours booking. Cannot be combined with other promotions.',
        isActive: true,
        promoCode: 'WEEKEND25',
        applicableServices: ['Public Pool', 'Kids Pool', 'VIP Pool'],
      ),
      PromoModel(
        id: '2',
        title: 'Early Bird Discount',
        description:
            'Book early morning reservations and get special discounts. Perfect for morning swim!',
        imageUrl: 'img/promo_early_bird.jpg',
        discountPercentage: 30.0,
        validUntil: '30 November 2024',
        termsAndConditions:
            'Applicable for minimum 2 hours booking. Cannot be combined with other promotions.',
        isActive: true,
        promoCode: 'EARLY30',
        applicableServices: ['Public Pool', 'Kids Pool', 'VIP Pool'],
      ),
      PromoModel(
        id: '3',
        title: 'Family Package',
        description:
            'Special family package with big discount. Invite family and friends to swim together!',
        imageUrl: 'img/promo_family.jpg',
        discountPercentage: 40.0,
        validUntil: '15 January 2025',
        termsAndConditions:
            'Minimum 4 people. Applicable for all pool types. Cannot be combined with other promotions.',
        isActive: true,
        promoCode: 'FAMILY40',
        applicableServices: ['Public Pool', 'Kids Pool', 'VIP Pool'],
      ),
      PromoModel(
        id: '4',
        title: 'Student Discount',
        description:
            'Special discount for students and university students. Show your student card.',
        imageUrl: 'img/promo_early_bird.jpg',
        discountPercentage: 20.0,
        validUntil: '28 February 2025',
        termsAndConditions: 'Must show student card.',
        isActive: true,
        promoCode: 'STUDENT20',
        applicableServices: ['Public Pool', 'Kids Pool', 'VIP Pool'],
      ),
      PromoModel(
        id: '5',
        title: 'Birthday Special',
        description:
            'Celebrate your birthday with special discount! Valid for 7 days before and after your birthday.',
        imageUrl: 'img/promo_weekend.jpg',
        discountPercentage: 50.0,
        validUntil: '31 December 2024',
        termsAndConditions:
            'Valid for 7 days before and after your birthday. Must show ID card.',
        isActive: true,
        promoCode: 'BIRTHDAY50',
        applicableServices: ['Public Pool', 'Kids Pool', 'VIP Pool'],
      ),
    ];
  }

  static PromoModel getPromoById(String id) {
    return getPromos().firstWhere((promo) => promo.id == id);
  }
}
