import 'package:get/get.dart';

import '../models/lesson_model.dart';

class LessonController extends GetxController {
  var lessons =
      <LessonModel>[
        LessonModel(
          id: '1',
          title: 'Les bases',
          session: 'Séance 4 : partie 1',
          duration: '32:45',
          isCompleted: true,
          isFavorite: true,
        ),
        LessonModel(
          id: '2',
          title: 'Exercice 2',
          session: 'Séance 4 : partie 2',
          duration: '26:33',
          isCompleted: false,
          isFavorite: false,
          type: 'exercise',
        ),
        LessonModel(
          id: '3',
          title: 'Exercice 3',
          session: 'Séance 4 : partie 3',
          duration: '26:33',
          isCompleted: true,
          isFavorite: true,
          type: 'exercise',
        ),
      ].obs;

  // Toggle favorite
  void toggleFavorite(String id) {
    final index = lessons.indexWhere((lesson) => lesson.id == id);
    if (index != -1) {
      final lesson = lessons[index];
      lessons[index] = LessonModel(
        id: lesson.id,
        title: lesson.title,
        session: lesson.session,
        duration: lesson.duration,
        isCompleted: lesson.isCompleted,
        isFavorite: !lesson.isFavorite,
        type: lesson.type,
      );
    }
  }

  // Filter
  List<LessonModel> getCourses() =>
      lessons.where((lesson) => lesson.type == 'course').toList();

  List<LessonModel> getExercises() =>
      lessons.where((lesson) => lesson.type == 'exercise').toList();
}
