import 'package:flutter/material.dart';

import '../profile_helper.dart';

class DeviceSyncSection extends StatelessWidget {
  const DeviceSyncSection({super.key});

  void _manageDevices(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Manage Devices"),
        content: const Text("Here you can sync or remove devices."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return profileCard(
      title: "Device Sync",
      icon: Icons.watch,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Fitbit: Connected"),
          Text("Apple Watch: Not connected"),
        ],
      ),
      onEdit: () => _manageDevices(context),
    );
  }
}
