class LessonModel {
  final String id;
  final String title;
  final String session;
  final String duration;
  final bool isCompleted;
  final bool isFavorite;
  final String type; // e.g., 'course', 'exercise'

  LessonModel({
    required this.id,
    required this.title,
    required this.session,
    required this.duration,
    this.isCompleted = false,
    this.isFavorite = false,
    this.type = 'course',
  });
}
