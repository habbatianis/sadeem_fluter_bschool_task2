import 'package:flutter/material.dart';

class LessonCardV2 extends StatelessWidget {
  final String title;
  final String session;
  final String duration;
  final bool isCompleted;
  final bool isFavorite;
  final Color playColor;

  const LessonCardV2({
    super.key,
    required this.title,
    required this.session,
    required this.duration,
    this.isCompleted = false,
    this.isFavorite = false,
    this.playColor = const Color(0xFF007C91), // default play button color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE9F4F8), // light blue background
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Play icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: playColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.play_arrow, color: Colors.white),
          ),
          const SizedBox(width: 12),

          // Lesson info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  session,
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    // Duration tag
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: playColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        duration,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (isCompleted)
                      Row(
                        children: [
                          const Icon(
                            Icons.circle,
                            color: Colors.green,
                            size: 10,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            "Terminé",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),

          // Star icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color:
                  isFavorite ? const Color(0xFFFFC107) : Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isFavorite ? Icons.star : Icons.star_border,
              color: isFavorite ? Colors.white : Colors.grey,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
