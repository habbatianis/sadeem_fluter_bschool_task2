import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/Lesson_Controller.dart';
import '../widgets/ModuleHeaderWidget.dart';
import '../widgets/lessoncad.dart';

class ModuleDetailPage extends StatelessWidget {
  final String moduleId;
  final String moduleTitle;

  const ModuleDetailPage({
    super.key,
    required this.moduleId,
    required this.moduleTitle,
  });

  @override
  Widget build(BuildContext context) {
    final LessonController controller = Get.put(LessonController());
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFD),
      body: SafeArea(
        child: Column(
          children: [
            ModuleHeaderWidget(
              title: moduleTitle,
              subtitle: moduleId,
              progress1: 80,
              progress2: 25,
            ),

            const SizedBox(height: 16),

            // Tabs (Tout / Cours / Exercices)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _buildFilterTab("Tout", isSelected: true),
                  _buildFilterTab("Cours"),
                  _buildFilterTab("Exercices"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Content List
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: controller.lessons.length,
                  itemBuilder: (context, index) {
                    return LessonCardV2(
                      title: controller.lessons[index].title,
                      session: controller.lessons[index].session,
                      duration: controller.lessons[index].duration,
                      isCompleted: controller.lessons[index].isCompleted,
                      isFavorite: controller.lessons[index].isFavorite,
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCircle(String percent, Color color) {
    return Stack(
      alignment: Alignment.center,
      children: [
        CircularProgressIndicator(
          value: double.parse(percent.replaceAll('%', '')) / 100,
          backgroundColor: Colors.grey.shade200,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          strokeWidth: 6,
        ),
        Text(percent, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildFilterTab(String label, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: isSelected ? null : Border.all(color: Colors.grey.shade400),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.grey.shade600,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
