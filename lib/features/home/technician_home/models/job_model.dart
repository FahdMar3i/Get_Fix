import 'package:latlong2/latlong.dart';

class JobModel {
  final String id;
  final String title;
  final String subtitle;
  final String price;
  final double distance;
  final String location;
  final String estTime;
  final String status;
  final DateTime createdAt;
  final String? imagePath;
  final LatLng? coordinates;
  final String? customerId;
  final String? technicianId;
  
  // Customer details
  final String? customerName;
  final String? customerAvatar;
  final String? customerPhone;

  JobModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.distance,
    required this.location,
    required this.estTime,
    required this.status,
    required this.createdAt,
    this.imagePath,
    this.coordinates,
    this.customerName,
    this.customerAvatar,
    this.customerPhone,
    this.customerId,
    this.technicianId,
  });

  factory JobModel.fromMap(Map<String, dynamic> map) {
    LatLng? coords;
    final lat = map['lat'];
    final lng = map['lng'];
    if (lat != null && lng != null) {
      coords = LatLng(
        (lat as num).toDouble(),
        (lng as num).toDouble(),
      );
    }

    final desc = (map['description'] ?? '') as String;
    final parts = desc.split(' - ');
    final title = parts.isNotEmpty ? parts.first : 'Service Request';
    final subtitle = parts.length > 1 ? parts.sublist(1).join(' - ') : 'General Service';

    // Parse customer profile join
    final profile = map['profiles'] as Map<String, dynamic>?;
    final cName = profile?['full_name'] as String?;
    final cAvatar = profile?['image_url'] as String?;
    final cPhone = profile?['phone'] as String?; // Note: phone might be null if not in profiles table

    return JobModel(
      id: map['id'] ?? '',
      title: title,
      subtitle: subtitle,
      price: map['price_offer'] != null
          ? '\$${(map['price_offer'] as num).toStringAsFixed(2)}'
          : '\$0.00',
      distance: 0.0,
      location: map['address'] ?? '',
      estTime: 'ASAP',
      status: map['status'] ?? 'pending',
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'])
          : DateTime.now(),
      coordinates: coords,
      imagePath: (map['photos'] is List && (map['photos'] as List).isNotEmpty)
          ? map['photos'][0]
          : null,
      customerName: cName,
      customerAvatar: cAvatar,
      customerPhone: cPhone,
      customerId: map['customer_id'],
      technicianId: map['technician_id'],
    );
  }

  JobModel copyWith({
    double? distance,
    String? status,
  }) {
    return JobModel(
      id: id,
      title: title,
      subtitle: subtitle,
      price: price,
      distance: distance ?? this.distance,
      location: location,
      estTime: estTime,
      status: status ?? this.status,
      createdAt: createdAt,
      imagePath: imagePath,
      coordinates: coordinates,
      customerName: customerName,
      customerAvatar: customerAvatar,
      customerPhone: customerPhone,
      customerId: customerId,
      technicianId: technicianId,
    );
  }
}
