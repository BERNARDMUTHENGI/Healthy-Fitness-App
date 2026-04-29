import 'package:flutter/material.dart';
import 'package:health_fit/ui_components/widget_helper.dart';

class CommunityView extends StatelessWidget {
  const CommunityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: underDevelopment(
          context,
          "Community Coming Soon!",
          "We're building a supportive space where you can\nconnect, share progress, and grow together.",
        Icons.group
      ),
    );
  }
}
