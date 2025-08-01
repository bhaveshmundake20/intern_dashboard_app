import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with TickerProviderStateMixin {
  final String internName = "Bhavesh Mundake";
  final String referralCode = "bhavesh2025";
  final int totalDonations = 5000;

  late AnimationController _controller;
  late Animation<double> _scale1;
  late Animation<double> _scale2;
  late Animation<double> _scale3;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _scale1 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.2, 0.5, curve: Curves.easeOut)),
    );
    _scale2 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.4, 0.7, curve: Curves.easeOut)),
    );
    _scale3 = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.6, 0.9, curve: Curves.easeOut)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Intern Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.leaderboard),
            onPressed: () => Navigator.pushNamed(context, '/leaderboard'),
          ),
          IconButton(
            icon: Icon(Icons.announcement),
            onPressed: () => Navigator.pushNamed(context, '/announcements'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: $internName", style: TextStyle(fontSize: 22)),
            SizedBox(height: 10),
            Text("Referral Code: $referralCode", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Total Donations: ₹$totalDonations", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            Text("Rewards:", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Row(
              children: [
                ScaleTransition(scale: _scale1, child: RewardCard(title: "Badge 1")),
                ScaleTransition(scale: _scale2, child: RewardCard(title: "Badge 2")),
                ScaleTransition(scale: _scale3, child: RewardCard(title: "Badge 3")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class RewardCard extends StatelessWidget {
  final String title;

  RewardCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(right: 12),
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text(title),
      ),
    );
  }
}
