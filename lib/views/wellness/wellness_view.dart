import 'package:flutter/material.dart';

import 'components/hydration_tracker.dart';
import 'components/mood_tracker.dart';
import 'components/sleep_tracker.dart';
import 'components/symptoms_tracker.dart';

class WellnessView extends StatelessWidget {
  const WellnessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _SectionHeader(title: "Mood"),
            MoodTracker(),

            SizedBox(height: 16),
            _SectionHeader(title: "Hydration"),
            HydrationTracker(),

            SizedBox(height: 16),
            _SectionHeader(title: "Sleep"),
            SleepTracker(),

            SizedBox(height: 16),
            _SectionHeader(title: "Symptoms"),
            SymptomTracker(),

            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }
}
