class CustomerProfileModel {
  final String id;
  final String fullName;
  final String email;
  final String? imageUrl;
  final String? phone;
  final String? city;
  final DateTime? createdAt;
  final int bookingsCount;
  final int reviewsCount;

  CustomerProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.imageUrl,
    this.phone,
    this.city,
    this.createdAt,
    this.bookingsCount = 0,
    this.reviewsCount = 0,
  });

  factory CustomerProfileModel.fromMap(
    Map<String, dynamic> profileMap,
    Map<String, dynamic>? customerMap, {
    int bookingsCount = 0,
    int reviewsCount = 0,
  }) {
    return CustomerProfileModel(
      id: profileMap['id'] ?? '',
      fullName: profileMap['full_name'] ?? 'Guest User',
      email: profileMap['email'] ?? '',
      imageUrl: profileMap['image_url'],
      phone: customerMap?['phone'],
      city: customerMap?['city'] ?? 'Not specified',
      createdAt: customerMap?['created_at'] != null
          ? DateTime.parse(customerMap!['created_at'])
          : null,
      bookingsCount: bookingsCount,
      reviewsCount: reviewsCount,
    );
  }
}
