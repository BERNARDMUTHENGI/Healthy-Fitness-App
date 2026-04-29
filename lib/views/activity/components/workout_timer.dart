import 'package:flutter/material.dart';

class WorkoutTimer extends StatelessWidget {
  final int secondsLeft;

  const WorkoutTimer({super.key, required this.secondsLeft});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Time Left", style: TextStyle(fontSize: 16, color: Colors.black54)),
        const SizedBox(height: 8),
        Text(
          "$secondsLeft sec",
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
