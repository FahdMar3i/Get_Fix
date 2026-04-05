// Model for job completed data
class JobCompletedModel {
  final String technicianName;
  final String technicianImage;
  final String technicianId;
  final String requestId;
  final DateTime completedAt;
  final double totalPrice;
  final String paymentMethod;
  final String serviceLocation;

  const JobCompletedModel({
    required this.technicianName,
    required this.technicianImage,
    required this.technicianId,
    required this.requestId,
    required this.completedAt,
    required this.totalPrice,
    required this.paymentMethod,
    required this.serviceLocation,
  });
}
