import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'leaderboard_page.dart';
import 'announcements_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Intern Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return _createRoute(LoginPage());
          case '/dashboard':
            return _createRoute(DashboardPage());
          case '/leaderboard':
            return _createRoute(LeaderboardPage());
          case '/announcements':
            return _createRoute(AnnouncementsPage());
          default:
            return null;
        }
      },
    );
  }

  // 👇 This adds slide animation to all page transitions
  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween(begin: Offset(1.0, 0.0), end: Offset.zero);
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
        return SlideTransition(position: tween.animate(curved), child: child);
      },
    );
  }
}
