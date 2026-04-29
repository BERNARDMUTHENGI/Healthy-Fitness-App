import 'package:flutter/material.dart';

class HydrationTracker extends StatelessWidget {
  const HydrationTracker({super.key});

  @override
  Widget build(BuildContext context) {
    double progress = 0.6; // 60% of daily goal
    int currentMl = 1200;
    int goalMl = 2000;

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
                Icon(Icons.water_drop, color: Colors.purple),
                SizedBox(width: 8),
                Text(
                  "Hydration",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Progress bar
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.blueAccent),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),

            // Details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("$currentMl ml", style: const TextStyle(fontWeight: FontWeight.w600)),
                Text("$goalMl ml goal", style: const TextStyle(color: Colors.grey)),
              ],
            ),

            const SizedBox(height: 16),

            // Quick Log Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {}, // Hook for adding water
                icon: const Icon(Icons.add, color: Colors.purple),
                label: const Text("Add Water"),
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
