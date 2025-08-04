import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/subject_controller.dart';
import '../widgets/appbar.dart';
import '../widgets/subject_card.dart';
import 'Module_Detail_Page.dart';

class SubjectView extends StatelessWidget {
  final SubjectController controller = Get.put(SubjectController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFC107), // Yellow background

      body: Column(
        children: [
          CustomAppBar(userName: 'Anis'),
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: controller.subjects.length,
                itemBuilder: (context, index) {
                  return sub_Card(
                    title: controller.subjects[index].name,
                    subtitle: controller.subjects[index].category,
                    imagePath: controller.subjects[index].image,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ModuleDetailPage(
                                moduleId: "1",
                                moduleTitle: controller.subjects[index].name,
                              ),
                        ),
                      );
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
