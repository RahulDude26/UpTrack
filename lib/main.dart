import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import 'package:UpTrack/providers/data_provider.dart';
import 'package:UpTrack/Navbar/navbar.dart';
import 'package:UpTrack/login_signup/login_screen.dart';
import 'package:UpTrack/login_signup/signup_screen.dart';
import 'package:UpTrack/login_signup/wrapper_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => StepTrackerProvider()..init(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

/// Wrapper widget to show "Do you want to exit?" on back button
class ExitAppWrapper extends StatelessWidget {
  final Widget child;

  const ExitAppWrapper({super.key, required this.child});

  Future<bool> _onWillPop(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xff1A1A1A), // dark background
        title: const Text(
          'Exit App',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Do you want to exit?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false), // Stay
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFFF8A00), // accent color
            ),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () => SystemNavigator.pop(), // Exit
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFFF8A00), // accent color
            ),
            child: const Text('Yes'),
          ),
        ],
      ),
    ) ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _onWillPop(context),
      child: child,
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (_) => const WrapperScreen(),
        '/home': (_) => const ExitAppWrapper(child: HomeScreen()),
        '/login': (_) => const LoginScreen(),
        '/signup': (_) => const SignUpScreen(),
      },
    );
  }
}