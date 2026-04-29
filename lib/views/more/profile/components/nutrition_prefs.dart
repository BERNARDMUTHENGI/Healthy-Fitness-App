import 'package:flutter/material.dart';

import '../profile_helper.dart';

class NutritionPreferencesSection extends StatelessWidget {
  const NutritionPreferencesSection({super.key});

  void _editPreferences(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Edit nutrition preferences form here"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return profileCard(
      title: "Nutrition Preferences",
      icon: Icons.restaurant,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Diet: Vegetarian"),
          Text("Allergies: None"),
          Text("Cuisine: Mediterranean"),
        ],
      ),
      onEdit: () => _editPreferences(context),
    );
  }
}
