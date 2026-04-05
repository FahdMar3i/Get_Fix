class ServiceRequestModel {
  final String? id;
  final String customerId;
  final String? technicianId;
  final String description;
  final double priceOffer;
  final List<String> photos;
  final String status;
  final bool isGlobal;
  final double? lat;
  final double? lng;
  final DateTime? createdAt;

  ServiceRequestModel({
    this.id,
    required this.customerId,
    this.technicianId,
    required this.description,
    required this.priceOffer,
    this.photos = const [],
    this.status = 'pending',
    required this.isGlobal,
    this.lat,
    this.lng,
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'customer_id': customerId,
      'technician_id': technicianId,
      'description': description,
      'price_offer': priceOffer,
      'photos': photos,
      'status': status,
      'is_global': isGlobal,
      'lat': lat,
      'lng': lng,
    };
  }
}
