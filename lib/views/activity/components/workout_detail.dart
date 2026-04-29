import 'package:flutter/material.dart';

class WorkoutDetailBottomSheet extends StatelessWidget {
  final String title;
  final int sets;
  final dynamic reps;
  final String instructions;

  const WorkoutDetailBottomSheet({
    super.key,
    required this.title,
    required this.sets,
    required this.reps,
    required this.instructions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Wrap(
        children: [
          Text(title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Text("Sets: $sets", style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 20),
              Text("Reps: $reps", style: const TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          Text(instructions, style: const TextStyle(fontSize: 15, color: Colors.grey)),
          // const SizedBox(height: 20),
          // ElevatedButton.icon(
          //   onPressed: () {
          //     Navigator.pop(context); // close sheet
          //     Navigator.pushNamed(context, '/session'); // open workout session
          //   },
          //   icon: const Icon(Icons.play_arrow),
          //   label: const Text("Start Workout"),
          //   style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
          // ),
        ],
      ),
    );
  }
}
