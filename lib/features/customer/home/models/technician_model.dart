class TechnicianModel {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final double distance;
  final String imageUrl;
  final String about;
  final int yearsExp;
  final int jobsDone;
  final String responseTime;
  final List<String> tags;
  final double servicePrice;
  final double? lat;
  final double? lng;

  TechnicianModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.imageUrl,
    this.about =
        "Certified professional with years of experience in the field. Committed to providing high-quality service and customer satisfaction with every job.",
    this.yearsExp = 5,
    this.jobsDone = 120,
    this.responseTime = "30m",
    this.tags = const ["Verified", "Professional", "Punctual"],
    this.servicePrice = 0.0,
    this.lat,
    this.lng,
  });

  TechnicianModel copyWith({
    String? id,
    String? name,
    String? specialty,
    double? rating,
    double? distance,
    String? imageUrl,
    String? about,
    int? yearsExp,
    int? jobsDone,
    String? responseTime,
    List<String>? tags,
    double? servicePrice,
    double? lat,
    double? lng,
  }) {
    return TechnicianModel(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      rating: rating ?? this.rating,
      distance: distance ?? this.distance,
      imageUrl: imageUrl ?? this.imageUrl,
      about: about ?? this.about,
      yearsExp: yearsExp ?? this.yearsExp,
      jobsDone: jobsDone ?? this.jobsDone,
      responseTime: responseTime ?? this.responseTime,
      tags: tags ?? this.tags,
      servicePrice: servicePrice ?? this.servicePrice,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  factory TechnicianModel.fromJson(Map<String, dynamic> json) {
    final userData = json['profiles'] as Map<String, dynamic>?;
    final fullName = userData?['full_name'] as String? ?? 'Unknown Technician';
    final image = userData?['image_url'] as String? ?? '';

    return TechnicianModel(
      id: json['id'] as String? ?? '',
      name: fullName,
      specialty: json['specialty'] as String? ?? 'General Provider',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      distance: 0.0,
      imageUrl: image,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      about:
          json['about'] as String? ??
          "Certified professional with years of experience in the field. Committed to providing high-quality service and customer satisfaction with every job.",
      yearsExp: json['years_exp'] as int? ?? 5,
      jobsDone: json['completed_jobs'] as int? ?? 120,
      responseTime: json['response_time'] as String? ?? "30m",
      tags:
          (json['tags'] as List?)?.map((e) => e.toString()).toList() ??
          const ["Verified", "Professional", "Punctual"],
      servicePrice: (json['service_price'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
