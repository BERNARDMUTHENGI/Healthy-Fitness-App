import 'package:flutter/material.dart';

class SymptomTracker extends StatelessWidget {
  const SymptomTracker({super.key});

  @override
  Widget build(BuildContext context) {
    final symptoms = ["Headache", "Fatigue", "Cough"];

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
                Icon(Icons.sick, color: Colors.purple),
                SizedBox(width: 8),
                Text("Symptoms", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),

            // Display logged symptoms
            if (symptoms.isEmpty)
              const Text("No symptoms logged today.", style: TextStyle(color: Colors.grey))
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: symptoms.map((s) {
                  return Chip(
                    label: Text(s),
                    backgroundColor: Colors.purple[50],
                    avatar: const Icon(Icons.warning_amber_rounded, color: Colors.purple, size: 16),
                  );
                }).toList(),
              ),

            const SizedBox(height: 12),

            // Log Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  // Open bottom sheet to select symptoms
                },
                icon: const Icon(Icons.add, color: Colors.purple),
                label: const Text("Log Symptoms"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.purple,
                  side: const BorderSide(color: Colors.purple),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
