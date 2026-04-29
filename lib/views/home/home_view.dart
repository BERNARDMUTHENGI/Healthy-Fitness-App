import 'package:flutter/material.dart';
import 'components/habit_tracker.dart';
import 'components/photo_reminder.dart';
import 'components/quick_logs.dart';
import 'components/todo_list.dart';
import 'components/wellness_check_in.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _HomeHeader(),
            SizedBox(height: 16),
            QuickLog(),
            SizedBox(height: 16),
            HabitsTracker(),
            SizedBox(height: 16),
            TodoList(),
            SizedBox(height: 16),
            WellnessCheckIn(),
            SizedBox(height: 16),
            ProgressPhotoReminder(),
            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good evening';
    } else {
      return 'Good night';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${getGreeting()}, John Paul 👋',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          '"Push harder than yesterday if you want a different tomorrow."',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        )
      ],
    );
  }
}
