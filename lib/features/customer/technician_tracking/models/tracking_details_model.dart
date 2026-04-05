class TrackingDetailsModel {
  final int estimatedMinutes;
  final String statusText;
  final String technicianName;
  final String technicianAvatar;
  final double technicianRating;
  final String technicianRole;
  final String jobTitle;
  final String jobSubtitle;
  final String locationTitle;
  final String locationSubtitle;

  TrackingDetailsModel({
    required this.estimatedMinutes,
    required this.statusText,
    required this.technicianName,
    required this.technicianAvatar,
    required this.technicianRating,
    required this.technicianRole,
    required this.jobTitle,
    required this.jobSubtitle,
    required this.locationTitle,
    required this.locationSubtitle,
  });
}
