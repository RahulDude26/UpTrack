import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:UpTrack/pages/Workout%20Screens/workout.dart';
import 'package:UpTrack/pages/Diet%20&%20Recipes/diet.dart';
import 'package:UpTrack/pages/reward.dart';
import 'package:UpTrack/pages/activity.dart';
import 'package:UpTrack/pages/profile.dart';
import 'package:UpTrack/utils/battery_optimization.dart'; // Import your utils

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    WorkoutHub(),
    DietPage(),
    CouponPage(),
    StepCounterPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();

    // Request battery optimization exemption on Android only
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (Platform.isAndroid) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        bool? dialogShown = prefs.getBool('batteryDialogShown');

        if (dialogShown != true) {
          // Show dialog explaining why the permission is needed
          bool userAgreed = await showDialog(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: const Color(0xff1A1A1A), // Updated background
              title: const Text(
                "Enable Background Tracking",
                style: TextStyle(color: Colors.white),
              ),
              content: const Text(
                "To track your steps accurately in the background, please allow battery optimization exemption.",
                style: TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFFF8A00), // Updated text color
                  ),
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFFF8A00), // Updated text color
                  ),
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text("Allow"),
                ),
              ],
            ),
          );

          // Mark dialog as shown
          await prefs.setBool('batteryDialogShown', true);

          if (userAgreed == true) {
            await requestIgnoreBatteryOptimizations();
          }
        }
      }
    });
  }

  void _changePage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),
      body: Container(
        decoration: const BoxDecoration(color: Color(0xff0F0F0F)),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xff0f0f0f),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            border: Border(
              top: BorderSide(
                color: const Color(0xFFFF8A00).withOpacity(0.4),
                width: 1.2,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildIcon(0, Icons.fitness_center_outlined, Icons.fitness_center),
              _buildIcon(1, Icons.local_dining_outlined, Icons.local_dining),
              _buildIcon(2, Icons.card_giftcard_outlined, Icons.card_giftcard),
              _buildIcon(3, Icons.show_chart_outlined, Icons.trending_up),
              _buildIcon(4, Icons.person_outline, Icons.person),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(int index, IconData icon, IconData activeIcon) {
    final bool isActive = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _changePage(index),
      behavior: HitTestBehavior.translucent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: isActive
            ? ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFFF8A00), Color(0xFFFFAB40)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Icon(activeIcon, size: 28, color: Colors.white),
        )
            : Icon(icon, size: 28, color: Colors.white70),
      ),
    );
  }
}