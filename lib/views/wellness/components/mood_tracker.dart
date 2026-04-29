import 'package:flutter/material.dart';

class MoodTracker extends StatelessWidget {
  const MoodTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final recentMoods = [
      {"day": "Mon", "mood": "😊"},
      {"day": "Tue", "mood": "😐"},
      {"day": "Wed", "mood": "😔"},
      {"day": "Thu", "mood": "😁"},
      {"day": "Fri", "mood": "😎"},
    ];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Today's Mood",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.more_vert, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 12),

            // Today’s Mood Display
            Row(
              children: const [
                Icon(Icons.mood, color: Colors.purple, size: 30),
                SizedBox(width: 12),
                Text("Happy", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 16),

            // Mood History Timeline
            const Text("Past Week", style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: recentMoods.map((item) {
                return Column(
                  children: [
                    Text(item['mood']!, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(item['day']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            // Add Mood Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {}, // future hook
                icon: const Icon(Icons.add_reaction, color: Colors.purple),
                label: const Text("Log Mood"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.purple,
                  side: const BorderSide(color: Colors.purple),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
