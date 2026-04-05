class RequestDetailsModel {
  final String serviceName;
  final String serviceCategory;
  final String basePrice;
  final String priceDescription;
  final String? technicianId;
  final String? assignedTechnicianName;
  final String? assignedTechnicianAvatar;
  final String? assignedTechnicianCategory;
  final double? assignedTechnicianRating;
  final int? assignedTechnicianJobs;
  final double? distanceInKm;
  final String? status;
  final String? requestId;
  final String? address;
  final double? lat;
  final double? lng;

  RequestDetailsModel({
    required this.serviceName,
    required this.serviceCategory,
    required this.basePrice,
    required this.priceDescription,
    this.technicianId,
    this.assignedTechnicianName,
    this.assignedTechnicianAvatar,
    this.assignedTechnicianCategory,
    this.assignedTechnicianRating,
    this.assignedTechnicianJobs,
    this.distanceInKm,
    this.status,
    this.requestId,
    this.address,
    this.lat,
    this.lng,
  });

  factory RequestDetailsModel.fromMap(Map<String, dynamic> map, {Map<String, dynamic>? techUserMap, Map<String, dynamic>? techDetailsMap}) {
    return RequestDetailsModel(
      serviceName: map['description'] ?? "Service",
      serviceCategory: "Repair Service",
      basePrice: map['price_offer'] != null ? "EGP ${map['price_offer']}" : "...",
      priceDescription: "Price offer from customer",
      status: map['status'],
      requestId: map['id']?.toString(),
      address: map['address'] ?? "452 Oak Lane, Apt 4B",
      technicianId: techDetailsMap?['id'],
      assignedTechnicianName: techUserMap?['full_name'],
      assignedTechnicianAvatar: techUserMap?['image_url'],
      assignedTechnicianCategory: techDetailsMap?['category'] ?? "Technician",
      assignedTechnicianRating: techDetailsMap?['rating']?.toDouble(),
      assignedTechnicianJobs: techDetailsMap?['completed_jobs'],
      distanceInKm: 0.0,
      lat: techDetailsMap?['lat']?.toDouble(),
      lng: techDetailsMap?['lng']?.toDouble(),
    );
  }

  RequestDetailsModel copyWith({double? distanceInKm}) {
    return RequestDetailsModel(
      serviceName: serviceName,
      serviceCategory: serviceCategory,
      basePrice: basePrice,
      priceDescription: priceDescription,
      technicianId: technicianId,
      assignedTechnicianName: assignedTechnicianName,
      assignedTechnicianAvatar: assignedTechnicianAvatar,
      assignedTechnicianCategory: assignedTechnicianCategory,
      assignedTechnicianRating: assignedTechnicianRating,
      assignedTechnicianJobs: assignedTechnicianJobs,
      distanceInKm: distanceInKm ?? this.distanceInKm,
      status: status,
      requestId: requestId,
      address: address,
      lat: lat,
      lng: lng,
    );
  }
}
