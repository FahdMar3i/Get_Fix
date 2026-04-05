class BookingModel {
  final String id;
  final String description;
  final String status;
  final double priceOffer;
  final DateTime createdAt;
  final String? technicianId;
  final String? technicianName;
  final String? technicianImage;
  final String? specialty;
  final String? customerId;

  BookingModel({
    required this.id,
    required this.description,
    required this.status,
    required this.priceOffer,
    required this.createdAt,
    this.technicianId,
    this.technicianName,
    this.technicianImage,
    this.specialty,
    this.customerId,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    // Joining profiles and technicians tables
    final profiles = json['profiles'] as Map<String, dynamic>?;
    
    // Handle technicians join which might return a List or Map
    Map<String, dynamic>? tech_data;
    final technicians = profiles?['technicians'];
    if (technicians is List && technicians.isNotEmpty) {
      tech_data = technicians[0] as Map<String, dynamic>?;
    } else if (technicians is Map) {
      tech_data = technicians as Map<String, dynamic>?;
    }

    return BookingModel(
      id: json['id'] as String? ?? '',
      description: json['description'] as String? ?? 'No description',
      status: json['status'] as String? ?? 'pending',
      priceOffer: (json['price_offer'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      technicianId: json['technician_id'] as String?,
      technicianName: profiles?['full_name'] as String? ?? (json['technician_id'] == null ? 'Searching for Technician...' : 'Unknown Technician'),
      technicianImage: profiles?['image_url'] as String?,
      specialty: tech_data?['specialty'] as String?,
      customerId: json['customer_id'] as String?,
    );
  }

  bool get isActive => 
      status == 'pending' || status == 'accepted' || status == 'in_progress';
}
