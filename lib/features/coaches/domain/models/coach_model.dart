/// Coach model
/// Represents a gym trainer/coach
class CoachModel {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  final String? imageUrl;

  const CoachModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
    this.imageUrl,
  });
}

