class LandlordProfile {
  const LandlordProfile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.businessName,
    required this.preferredLanguage,
    required this.city,
    required this.country,
    required this.createdAt,
  });

  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String? businessName;
  final String preferredLanguage;
  final String city;
  final String country;
  final DateTime createdAt;
}
