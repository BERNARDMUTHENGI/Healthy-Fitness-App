import 'package:flutter/material.dart';

class ProgressPhotoReminder extends StatelessWidget {
  const ProgressPhotoReminder({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.indigo[50],
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: const [
            Icon(Icons.camera_alt, color: Colors.indigo),
            SizedBox(width: 12),
            Expanded(child: Text("Don't forget to take your progress photo today!")),
          ],
        ),
      ),
    );
  }
}
