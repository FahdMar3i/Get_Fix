class ReviewModel {
  final String id;
  final String requestId;
  final String customerId;
  final String customerName;
  final String? customerImageUrl;
  final String technicianId;
  final int rating;
  final String comment;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.requestId,
    required this.customerId,
    required this.customerName,
    this.customerImageUrl,
    required this.technicianId,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory ReviewModel.fromMap(Map<String, dynamic> map) {
    // Handle cases where profiles might be a List (PostgREST join variations)
    final dynamic profileJson = map['profiles'];
    Map<String, dynamic>? profileData;
    
    if (profileJson is List && profileJson.isNotEmpty) {
      profileData = profileJson[0] as Map<String, dynamic>?;
    } else if (profileJson is Map) {
      profileData = profileJson as Map<String, dynamic>?;
    }
    
    return ReviewModel(
      id: map['id'] as String? ?? '',
      requestId: map['request_id'] as String? ?? '',
      customerId: map['customer_id'] as String? ?? '',
      customerName: profileData?['full_name'] as String? ?? 'Anonymous',
      customerImageUrl: profileData?['image_url'] as String?,
      technicianId: map['technician_id'] as String? ?? '',
      rating: map['rating'] as int? ?? 5,
      comment: map['comment'] as String? ?? '',
      createdAt: DateTime.parse(map['created_at'] as String? ?? DateTime.now().toIso8601String()),
    );
  }
}
