
import 'package:flutter/material.dart';

class WorkoutMediaCard extends StatelessWidget {
  final Map<String, dynamic> exercise;

  const WorkoutMediaCard({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    final imageUrl = exercise['gif'] ?? exercise['image'] ?? ''; // Optional

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: imageUrl.isNotEmpty
            ? Image.network(imageUrl, fit: BoxFit.cover, height: 200, width: double.infinity)
            : Image.asset("assets/images/ic_workout_holder.png", height: 200, width: double.infinity, fit: BoxFit.cover),
      ),
    );
  }
}
