import 'package:flutter/material.dart';

class HabitsTracker extends StatelessWidget {
  const HabitsTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daily Habits',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Hydration Tracker
            _habitRow(
              icon: Icons.water_drop,
              label: 'Hydration',
              child: LinearProgressIndicator(
                value: 0.6, // 60% of hydration goal met
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
              ),
            ),

            const SizedBox(height: 12),

            // Bottom Row: Meals and Workout side by side
            Row(
              children: [
                // Meals
                Expanded(
                  child: _habitBox(
                    icon: Icons.restaurant,
                    label: 'Meals',
                    child: Row(
                      children: [
                        _mealIcon('B'), // Breakfast
                        _mealIcon('L'), // Lunch
                        _mealIcon('D'), // Dinner
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Workout
                Expanded(
                  child: _habitBox(
                    icon: Icons.fitness_center,
                    label: 'Workout',
                    child: const Text(
                      '75% complete',
                      style: TextStyle(fontWeight: FontWeight.w600, color: Colors.green),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

          ],
        ),
      ),
    );
  }

  Widget _habitRow({required IconData icon, required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.deepPurple),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  Widget _habitBox({required IconData icon, required String label, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.deepPurple),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  Widget _mealIcon(String label) {
    // Mock: Breakfast and Dinner are done
    bool isDone = label != 'L';

    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isDone ? Colors.green[100] : Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: TextStyle(color: isDone ? Colors.green[1000] : Colors.grey[700])),
    );
  }
}
