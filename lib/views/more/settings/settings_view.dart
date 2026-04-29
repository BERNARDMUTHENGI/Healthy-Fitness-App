import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.purple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionHeader(title: 'Account Settings'),
          _settingTile(context, Icons.lock, 'Change Password', () {}),
          _settingTile(context, Icons.logout, 'Sign Out', () {}),

          const SizedBox(height: 24),
          const _SectionHeader(title: 'App Preferences'),
          _settingTile(context, Icons.color_lens, 'Theme', () => _showThemeDialog(context)),
          _settingTile(context, Icons.language, 'Language', () => _showLanguageDialog(context)),
          _settingTile(context, Icons.notifications, 'Notifications', () => _showNotificationDialog(context)),

          const SizedBox(height: 24),
          const _SectionHeader(title: 'Device & Data'),
          _settingTile(context, Icons.watch, 'Connect Wearables', () {}),
          _settingTile(context, Icons.sync, 'Sync to Cloud', () {}),
          _settingTile(context, Icons.download, 'Export My Data', () {}),

          const SizedBox(height: 24),
          const _SectionHeader(title: 'Customization'),
          _settingTile(context, Icons.straighten, 'Units of Measurement', () => _showUnitDialog(context)),
          _settingTile(context, Icons.record_voice_over, 'Coach Tone', () => _showCoachToneBottomSheet(context)),

          const SizedBox(height: 24),
          const _SectionHeader(title: 'Support'),
          _settingTile(context, Icons.bug_report, 'Report a Bug', () {}),
          _settingTile(context, Icons.feedback, 'Send Feedback', () {}),

          const SizedBox(height: 24),
          const _SectionHeader(title: 'About'),
          _settingTile(context, Icons.privacy_tip, 'Privacy Policy', () {}),
          _settingTile(context, Icons.info_outline, 'App Version 1.0.0', null),
        ],
      ),
    );
  }

  Widget _settingTile(BuildContext context, IconData icon, String title, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(title),
      onTap: onTap,
    );
  }

  void _showThemeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Select Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(title: Text('Light')),
            ListTile(title: Text('Dark')),
            ListTile(title: Text('System Default')),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(title: Text('English')),
            ListTile(title: Text('Swahili')),
            ListTile(title: Text('French')),
          ],
        ),
      ),
    );
  }

  void _showNotificationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Notifications'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              value: true,
              onChanged: (_) {},
              title: const Text('Daily Reminders'),
            ),
            SwitchListTile(
              value: false,
              onChanged: (_) {},
              title: const Text('Workout Alerts'),
            ),
          ],
        ),
      ),
    );
  }

  void _showUnitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Units of Measurement'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            ListTile(title: Text('Metric')),
            ListTile(title: Text('Imperial')),
          ],
        ),
      ),
    );
  }

  void _showCoachToneBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('Coach Tone', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            ListTile(title: Text('Friendly')),
            ListTile(title: Text('Motivational')),
            ListTile(title: Text('Tough Love')),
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54),
      ),
    );
  }
}
