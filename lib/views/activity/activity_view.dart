import 'package:flutter/material.dart';
import 'package:health_fit/views/activity/workout_data.dart';
import 'components/workout_detail.dart';
import 'components/workout_session_page.dart';

class ActivityView extends StatefulWidget {
  const ActivityView({super.key});

  @override
  State<ActivityView> createState() => _ActivityViewState();
}

class _ActivityViewState extends State<ActivityView> {
  final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  int selectedDay = 0;

  @override
  Widget build(BuildContext context) {
    final currentDay = days[selectedDay];
    final exercises = weeklyWorkouts[currentDay] ?? [];

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Your Weekly Plan",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ChoiceChip(
                  label: Text(days[index]),
                  selected: selectedDay == index,
                  selectedColor: Colors.purple,
                  onSelected: (_) => setState(() => selectedDay = index),
                  labelStyle: TextStyle(
                    color: selectedDay == index ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: exercises.isEmpty
                ? const Center(child: Text("No workouts for this day"))
                : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              itemCount: exercises.length,
              itemBuilder: (context, index) {
                final ex = exercises[index];
                final displayInfo = ex.containsKey("duration")
                    ? "${ex["duration"]} secs"
                    : "${ex["sets"]} sets x ${ex["reps"]} reps";

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Icon(
                      ex.containsKey("duration") ? Icons.timer : Icons.fitness_center,
                      color: Colors.purple,
                    ),
                    title: Text(ex["name"] ?? ""),
                    subtitle: Text(displayInfo),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        builder: (_) => WorkoutDetailBottomSheet(
                          title: ex['name'],
                          sets: ex['sets'],
                          reps: ex.containsKey("duration")
                              ? "${ex["duration"]} secs"
                              : "${ex["reps"]} reps",
                          instructions: ex['notes'],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: exercises.isEmpty
          ? null
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => WorkoutSessionPage(exercises: exercises),
              ),
            );
          },
          icon: const Icon(Icons.play_arrow, color: Colors.white,),
          label: const Text("Start Workout", style: TextStyle(color: Colors.white),),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
