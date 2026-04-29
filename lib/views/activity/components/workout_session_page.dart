import 'dart:async';
import 'package:flutter/material.dart';
import 'package:health_fit/views/activity/components/workout_header.dart';
import 'package:health_fit/views/activity/components/workout_media.dart';
import 'package:health_fit/views/activity/components/workout_nav_buttons.dart';
import 'package:health_fit/views/activity/components/workout_notes.dart';
import 'package:health_fit/views/activity/components/workout_timer.dart';

class WorkoutSessionPage extends StatefulWidget {
  final List<Map<String, dynamic>> exercises;

  const WorkoutSessionPage({super.key, required this.exercises});

  @override
  State<WorkoutSessionPage> createState() => _WorkoutSessionPageState();
}

class _WorkoutSessionPageState extends State<WorkoutSessionPage> {
  int currentIndex = 0;
  Timer? _timer;
  int _secondsLeft = 0;

  Map<String, dynamic> get currentExercise => widget.exercises[currentIndex];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer(int seconds) {
    _timer?.cancel();
    setState(() => _secondsLeft = seconds);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
        nextExercise();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void nextExercise() {
    if (currentIndex < widget.exercises.length - 1) {
      setState(() => currentIndex++);
      if (currentExercise.containsKey('duration')) {
        startTimer(currentExercise['duration']);
      } else {
        _timer?.cancel();
      }
    }
  }

  void previousExercise() {
    if (currentIndex > 0) {
      setState(() => currentIndex--);
      if (currentExercise.containsKey('duration')) {
        startTimer(currentExercise['duration']);
      } else {
        _timer?.cancel();
      }
    }
  }

  @override
  void initState() {
    super.initState();
    if (currentExercise.containsKey('duration')) {
      startTimer(currentExercise['duration']);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTimed = currentExercise.containsKey('duration');

    return Scaffold(
      appBar: AppBar(
        title: Text("Workout ${currentIndex + 1}/${widget.exercises.length}"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            WorkoutHeader(exercise: currentExercise),
            const SizedBox(height: 16),
            if (isTimed)
              WorkoutTimer(secondsLeft: _secondsLeft),
            WorkoutMediaCard(exercise: currentExercise),
            const SizedBox(height: 16),
            WorkoutInstructions(instructions: currentExercise['notes']),
            const Spacer(),
            NavigationButtons(
              isLast: currentIndex == widget.exercises.length - 1,
              onNext: currentIndex == widget.exercises.length - 1
                  ? () => Navigator.pop(context)
                  : nextExercise,
              onPrevious: previousExercise,
            ),
          ],
        ),
      ),
    );
  }
}
