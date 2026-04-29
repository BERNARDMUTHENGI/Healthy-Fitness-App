import 'package:flutter/material.dart';
import 'package:health_fit/views/more/community/community_view.dart';
import 'package:health_fit/views/more/music/music_view.dart';
import 'package:health_fit/views/more/settings/settings_view.dart';

import '../more/profile/profile_view.dart';

void showMoreOptions(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('Account'),
            onTap: () {
              Navigator.pop(context);
              // Navigate or perform action
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileView()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.music_note),
            title: Text('Music'),
            onTap: () {
              Navigator.pop(context);
              // Navigate or perform action
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MusicView()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.people),
            title: Text('Community'),
            onTap: () {
              Navigator.pop(context);
              // Navigate or perform action
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CommunityView()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              // Navigate or perform action
              // Navigate or perform action
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsView()),
              );
            },
          ),

        ],
      );
    },
  );
}
