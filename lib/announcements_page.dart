import 'package:flutter/material.dart';

class AnnouncementsPage extends StatelessWidget {
  final List<String> announcements = [
    "🎉 Bhavesh raised ₹5000! Great job!",
    "🚀 Riya unlocked her second reward!",
    "🎖️ New badge awarded to Aman.",
    "🏆 Sneha crossed 3000 mark!",
    "🔥 Monthly leaderboard updated!",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Announcements")),
      body: ListView.builder(
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.campaign, color: Colors.deepPurple),
            title: Text(announcements[index]),
          );
        },
      ),
    );
  }
}
