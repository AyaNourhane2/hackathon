import 'package:flutter/material.dart';
import 'package:hackathon_app/pages/auth_page.dart';
import 'package:hackathon_app/pages/home_page.dart';
import 'package:hackathon_app/pages/profile_page.dart';
import 'package:hackathon_app/pages/settings_page.dart';
import 'package:hackathon_app/pages/search_page.dart';
import 'package:hackathon_app/pages/notifications_page.dart';
import 'package:hackathon_app/theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/auth',
      routes: {
        '/auth': (context) => const AuthPage(),
        '/home': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/settings': (context) => const SettingsPage(),
        '/search': (context) => const SearchPage(),
        '/notifications': (context) => const NotificationsPage(),
      },
    );
  }
}