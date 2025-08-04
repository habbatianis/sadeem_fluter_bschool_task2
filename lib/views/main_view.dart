import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/navigation_controller.dart';
import 'Favorites_View.dart';
import 'Matieres_View.dart';
import 'Profile_View.dart';
import 'Zoom_View.dart';
import 'subject_view.dart';

class MainView extends StatelessWidget {
  final NavigationController navController = Get.put(NavigationController());

  final List<Widget> pages = [
    SubjectView(),
    FavoritesView(),
    ZoomView(),
    ProfileView(),
    MatieresView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: pages[navController.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changePage,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
            BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favoris"),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: "Cours"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
            BottomNavigationBarItem(
              icon: Icon(Icons.content_paste_go),
              label: "Matieres",
            ),
          ],
        ),
      );
    });
  }
}
