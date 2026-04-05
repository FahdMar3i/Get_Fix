class TechnicianProfileModel {
  final String id;
  final String fullName;
  final String email;
  final String imageUrl;
  final String specialty;
  final double rating;
  final int reviewCount;
  final int completedJobs;
  final double earnings;
  final bool isOnline;
  final String location;
  final double? lat;
  final double? lng;

  TechnicianProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.imageUrl,
    required this.specialty,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.completedJobs = 0,
    this.earnings = 0.0,
    this.isOnline = false,
    this.location = "Austin, TX", 
    this.lat,
    this.lng,
  });

  factory TechnicianProfileModel.fromMap({
    required Map<String, dynamic> profileMap,
    required Map<String, dynamic> technicianMap,
    required double earnings,
    required int reviewCount,
  }) {
    return TechnicianProfileModel(
      id: profileMap['id'] ?? '',
      fullName: profileMap['full_name'] ?? 'No Name',
      email: profileMap['email'] ?? '',
      imageUrl: profileMap['image_url'] ?? '',
      specialty: technicianMap['specialty'] ?? 'Technician',
      rating: double.tryParse(technicianMap['rating']?.toString() ?? '0') ?? 0.0,
      reviewCount: reviewCount,
      completedJobs: technicianMap['completed_jobs'] ?? 0,
      earnings: earnings,
      isOnline: technicianMap['is_online'] ?? false,
      lat: (technicianMap['lat'] as num?)?.toDouble(),
      lng: (technicianMap['lng'] as num?)?.toDouble(),
    );
  }

  TechnicianProfileModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? imageUrl,
    String? specialty,
    double? rating,
    int? reviewCount,
    int? completedJobs,
    double? earnings,
    bool? isOnline,
    String? location,
    double? lat,
    double? lng,
  }) {
    return TechnicianProfileModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      completedJobs: completedJobs ?? this.completedJobs,
      earnings: earnings ?? this.earnings,
      isOnline: isOnline ?? this.isOnline,
      location: location ?? this.location,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }
}
