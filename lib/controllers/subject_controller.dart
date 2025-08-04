import 'package:get/get.dart';

import '../models/subject_model.dart';

class SubjectController extends GetxController {
  var subjects =
      <SubjectModel>[
        SubjectModel(
          name: 'Arabe',
          image: 'assets/arab.png',
          category: 'Troisième année',
        ),
        SubjectModel(
          name: 'Science',
          image: 'assets/science.png',
          category: 'Deuxième année',
        ),
        SubjectModel(
          name: 'Physique',
          image: 'assets/physiq.png',
          category: 'Première année',
        ),
        SubjectModel(
          name: 'Math',
          image: 'assets/math.png',
          category: 'Terminale',
        ),
        SubjectModel(
          name: 'Philosophie',
          image: 'assets/philo.png',
          category: 'Terminale',
        ),
        SubjectModel(
          name: 'Physique 2',
          image: 'assets/physic2.png',
          category: 'Deuxième année',
        ),
      ].obs;
}
