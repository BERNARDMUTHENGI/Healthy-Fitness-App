import 'package:flutter/material.dart';

class WorkoutInstructions extends StatelessWidget {
  final dynamic instructions;

  const WorkoutInstructions({super.key, required this.instructions});

  @override
  Widget build(BuildContext context) {
    final content = instructions is List
        ? instructions.join("\n• ")
        : instructions.toString();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 6), // Optional spacing between cards
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "• $content",
        style: const TextStyle(fontSize: 16, height: 1.5),
      ),
    );

  }
}
