/// Class model
/// Represents a gym class/workout session
class ClassModel {
  final String id;
  final String title;
  final String time;
  final String date;
  final String coachName;
  final String? coachImage;
  final double coachRating;
  final int availableSpots;
  final ClassType type;
  final String description;
  final List<String> benefits;
  final List<String> contraindications;
  final List<String> images;

  const ClassModel({
    required this.id,
    required this.title,
    required this.time,
    required this.date,
    required this.coachName,
    this.coachImage,
    required this.coachRating,
    required this.availableSpots,
    required this.type,
    required this.description,
    required this.benefits,
    required this.contraindications,
    required this.images,
  });

  String get timeRange => time;
  
  String get displayDate => date;
}

enum ClassType {
  airStrong,
  healthySpine,
  bootcamp,
  stretching,
  pilates,
  yoga,
  dance,
}

extension ClassTypeExtension on ClassType {
  String get displayName {
    switch (this) {
      case ClassType.airStrong:
        return 'AIR strong';
      case ClassType.healthySpine:
        return 'Здоровая спина';
      case ClassType.bootcamp:
        return 'Bootcamp (ягодицы & пресс)';
      case ClassType.stretching:
        return 'Stretching Mix';
      case ClassType.pilates:
        return 'Pilates MAT';
      case ClassType.yoga:
        return 'Йога';
      case ClassType.dance:
        return 'HIGH HEELS';
    }
  }

  int get colorCode {
    switch (this) {
      case ClassType.airStrong:
        return 0xFFFFA726; // Orange
      case ClassType.healthySpine:
        return 0xFF66BB6A; // Green
      case ClassType.bootcamp:
        return 0xFF9C27B0; // Purple
      case ClassType.stretching:
        return 0xFFEF5350; // Red
      case ClassType.pilates:
        return 0xFF4CAF50; // Light Green
      case ClassType.yoga:
        return 0xFF42A5F5; // Blue
      case ClassType.dance:
        return 0xFFEC407A; // Pink
    }
  }
}

