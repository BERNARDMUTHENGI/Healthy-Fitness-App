import 'package:flutter/material.dart';

class SleepTracker extends StatelessWidget {
  const SleepTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final sleepStart = "10:30 PM";
    final sleepEnd = "6:45 AM";
    final totalSleep = "8h 15m";
    final quality = 4; // out of 5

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
              children: const [
                Icon(Icons.bedtime, color: Colors.purple),
                SizedBox(width: 8),
                Text(
                  "Sleep",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Sleep details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("🕒 $sleepStart → $sleepEnd", style: const TextStyle(fontSize: 14)),
                Text("🛌 $totalSleep", style: const TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 8),

            // Sleep quality stars
            Row(
              children: List.generate(5, (i) {
                return Icon(
                  Icons.star,
                  size: 20,
                  color: i < quality ? Colors.orange : Colors.grey[300],
                );
              }),
            ),

            const SizedBox(height: 12),

            // Edit / Log button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // You can launch a bottom sheet here to set sleep start, end, and quality
                },
                icon: const Icon(Icons.edit, color: Colors.purple),
                label: const Text("Log Sleep"),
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
