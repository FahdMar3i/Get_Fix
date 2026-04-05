class OnboardingModel {
  final String title;
  final String subtitle;
  final String imagePath;
  final String? highlightText;

  OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    this.highlightText,
  });
}
