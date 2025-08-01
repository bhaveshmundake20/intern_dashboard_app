import 'package:flutter/material.dart';

class LeaderboardPage extends StatefulWidget {
  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  final List<Map<String, dynamic>> leaderboardData = [
    {"name": "Bhavesh", "donation": 5000},
    {"name": "Riya", "donation": 4200},
    {"name": "Aman", "donation": 3900},
    {"name": "Sneha", "donation": 3600},
    {"name": "Yash", "donation": 3100},
  ];

  final List<bool> _visibleItems = [false, false, false, false, false];

  @override
  void initState() {
    super.initState();
    _fadeInList();
  }

  void _fadeInList() async {
    for (int i = 0; i < _visibleItems.length; i++) {
      await Future.delayed(Duration(milliseconds: 150));
      setState(() {
        _visibleItems[i] = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leaderboard")),
      body: ListView.builder(
        itemCount: leaderboardData.length,
        itemBuilder: (context, index) {
          final user = leaderboardData[index];
          return AnimatedOpacity(
            opacity: _visibleItems[index] ? 1.0 : 0.0,
            duration: Duration(milliseconds: 400),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(user['name']),
              trailing: Text('₹${user['donation']}'),
            ),
          );
        },
      ),
    );
  }
}
