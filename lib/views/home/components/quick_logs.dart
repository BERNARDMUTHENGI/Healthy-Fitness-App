import 'package:flutter/material.dart';

class QuickLog extends StatelessWidget {
  const QuickLog({super.key});

  @override
  Widget build(BuildContext context) {
    final items = ['💧 Water', '🍎 Meal', '😌 Mood', '🏃‍♂️ Workout'];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Quick Log', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: items.map((label) {
                return Chip(label: Text(label));
              }).toList(),
            )
          ],
        ),
      ),
    );
  }
}