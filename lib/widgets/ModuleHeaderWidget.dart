import 'package:flutter/material.dart';

class ModuleHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final double progress1;
  final double progress2;

  const ModuleHeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.progress1,
    required this.progress2,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF02537333), // light blue background
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: Back - Logo - AppName - Notification
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_ios, size: 20),
              ),
              const SizedBox(width: 18),
              Image.asset(
                'assets/logo.png',
                height: 32,
                color: Color(0xFF025373),
              ), // Replace with your asset
              const SizedBox(width: 8),
              const Text(
                "Bschool",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003A5D),
                ),
              ),
              const Spacer(),
              Stack(
                children: [
                  const Icon(Icons.notifications_none, size: 28),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '3',
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Title and subtitle

          // Progress Indicators
          Row(
            children: [
              Column(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF007C91),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'chapiter ${subtitle}',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ],
              ),

              const SizedBox(width: 150),
              _buildProgressCircle(progress1, Colors.blue),
              const SizedBox(width: 16),
              _buildProgressCircle(progress2, Colors.amber),
            ],
          ),

          const SizedBox(height: 8),
          const Divider(thickness: 1),
        ],
      ),
    );
  }

  Widget _buildProgressCircle(double value, Color color) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 40,
          width: 40,
          child: CircularProgressIndicator(
            value: value / 100,
            strokeWidth: 4,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        Text(
          '${value.toInt()}%',
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
