import 'package:flutter/material.dart';
import 'package:health_fit/constants.dart';

import '../activity/activity_view.dart';
import '../coach/coach_view.dart';
import '../home/home_view.dart';
import '../more/profile/profile_view.dart';
import '../nutrition/nutrition_view.dart';
import '../wellness/wellness_view.dart';
import 'core_ui_helper.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  MainNavigationState createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    HomeView(),
    CoachView(),
    NutritionView(),
    ActivityView(),
    WellnessView(),
  ];

  final List<String> _titles = [
    "Home",
    "Coach",
    "Nutrition",
    "Activity",
    "Wellness",
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, // remove shadow to use a custom line
        titleSpacing: 16,
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.chat_bubble_outline),
          //   color: purpleColor,
          //   iconSize: 26,
          //   onPressed: () {
          //     // TODO: Handle chat action
          //   },
          // ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                // TODO: Handle account action
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileView()),
                );
              },
              child: CircleAvatar(
                backgroundColor: purpleColor,
                radius: 18,
                child: const Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: Colors.grey.shade300,
            height: 1.0,
          ),
        ),
      ),

      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: _tabs[_currentIndex],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          currentIndex: _currentIndex,
          selectedItemColor: purpleColor,
          unselectedItemColor: Colors.grey[500],
          selectedFontSize: 13,
          unselectedFontSize: 11,
          iconSize: 26,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          onTap: (i) {
            if (i == 5) {
              showMoreOptions(context);
            } else {
              setState(() => _currentIndex = i);
            }
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.sports_gymnastics),
              label: 'Coach',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.restaurant),
              label: 'Nutrition',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.local_activity),
              label: 'Activity',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.report),
              label: 'Wellness',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.more_horiz),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
