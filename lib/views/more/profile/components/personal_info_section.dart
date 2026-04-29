import 'package:flutter/material.dart';

import '../profile_helper.dart';

class PersonalInfoSection extends StatelessWidget {
  const PersonalInfoSection({super.key});

  void _editPersonalInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Edit personal info form here"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return profileCard(
      title: "Personal Info",
      icon: Icons.person,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Name: John Paul"),
          Text("Pronouns: He/Him"),
          Text("Goal: Build Muscle"),
        ],
      ),
      onEdit: () => _editPersonalInfo(context),
    );
  }
}
