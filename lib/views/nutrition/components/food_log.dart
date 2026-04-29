import 'package:flutter/material.dart';

class FoodLogSection extends StatelessWidget {
  const FoodLogSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Today's Food Log",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),
            _foodEntry("🍳 Breakfast", "Oatmeal, banana, black coffee"),
            const SizedBox(height: 8),
            _foodEntry("🥗 Lunch", "Grilled chicken, salad, water"),
            const SizedBox(height: 8),
            _foodEntry("🍝 Dinner", "Pasta, tomato sauce, apple juice"),
            const SizedBox(height: 8),
            _foodEntry("🍫 Snacks", "Protein bar"),
          ],
        ),
      ),
    );
  }

  Widget _foodEntry(String meal, String details) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(meal, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(details, style: const TextStyle(color: Colors.black87)),
        )
      ],
    );
  }
}
