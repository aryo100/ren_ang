class PromoModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double discountPercentage;
  final String validUntil;
  final String termsAndConditions;
  final bool isActive;
  final String promoCode;
  final List<String> applicableServices;

  PromoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.discountPercentage,
    required this.validUntil,
    required this.termsAndConditions,
    required this.isActive,
    required this.promoCode,
    required this.applicableServices,
  });

  factory PromoModel.fromJson(Map<String, dynamic> json) {
    return PromoModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
      validUntil: json['validUntil'] ?? '',
      termsAndConditions: json['termsAndConditions'] ?? '',
      isActive: json['isActive'] ?? false,
      promoCode: json['promoCode'] ?? '',
      applicableServices: List<String>.from(json['applicableServices'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'discountPercentage': discountPercentage,
      'validUntil': validUntil,
      'termsAndConditions': termsAndConditions,
      'isActive': isActive,
      'promoCode': promoCode,
      'applicableServices': applicableServices,
    };
  }
}
