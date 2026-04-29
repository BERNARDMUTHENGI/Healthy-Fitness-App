import 'package:flutter/material.dart';

import 'components/coach_settings_section.dart';
import 'components/device_sync_section.dart';
import 'components/nutrition_prefs.dart';
import 'components/personal_info_section.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          PersonalInfoSection(),
          SizedBox(height: 16),
          NutritionPreferencesSection(),
          SizedBox(height: 16),
          DeviceSyncSection(),
          SizedBox(height: 16),
          CoachSettingsSection(),
        ],
      ),
    );
  }
}
