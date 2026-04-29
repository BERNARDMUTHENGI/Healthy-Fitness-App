import 'package:flutter/material.dart';

import '../profile_helper.dart';

class CoachSettingsSection extends StatelessWidget {
  const CoachSettingsSection({super.key});

  void _editCoachSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Adjust tone and message frequency here"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return profileCard(
      title: "Coach Settings",
      icon: Icons.chat_bubble_outline,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Tone: Motivational"),
          Text("Message Frequency: Daily"),
        ],
      ),
      onEdit: () => _editCoachSettings(context),
    );
  }
}
