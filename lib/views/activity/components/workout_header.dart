import 'package:flutter/material.dart';

class WorkoutHeader extends StatelessWidget {
  final Map<String, dynamic> exercise;

  const WorkoutHeader({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final isTimed = exercise.containsKey('duration');
    final textStyle = TextStyle(fontSize: 18, color: Colors.grey[700]);

    return Column(
      children: [
        Text(exercise['name'],
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          isTimed
              ? "${exercise['duration']} secs"
              : "${exercise['sets']} sets × ${exercise['reps']} reps",
          style: textStyle,
        ),
      ],
    );
  }
}
