import 'package:flutter/material.dart';
import 'package:health_fit/ui_components/widget_helper.dart';

class MusicView extends StatelessWidget {
  const MusicView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: underDevelopment(
          context,
          "Music Coming Soon!",
          "We're building a supportive space where you can\nblast, play, and listen to fav music as you workout.",
        Icons.music_note
      ),
    );
  }
}
