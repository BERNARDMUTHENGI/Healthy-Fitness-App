import 'package:flutter/material.dart';

class WellnessCheckIn extends StatelessWidget {
  const WellnessCheckIn({super.key});

  @override
  Widget build(BuildContext context) {
    final wellness = {'Mood': '😊', 'Energy': '⚡⚡', 'Pain': '😐'};

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Wellness Check-In', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: wellness.entries.map((entry) {
                return Column(
                  children: [
                    Text(entry.value, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(entry.key),
                  ],
                );
              }).toList(),
            )
          ],
        ),
      ),
    );
  }
}