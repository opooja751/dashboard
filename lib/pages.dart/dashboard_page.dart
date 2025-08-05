// ignore_for_file: prefer_const_constructors_in_immutables, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages.dart/widgets.dart/reward_card.dart';
import 'package:flutter_application_1/pages.dart/leaderboard_page.dart';
import 'package:flutter_application_1/pages.dart/announcements_page.dart';


class DashboardPage extends StatelessWidget {
  final String name;

  DashboardPage({required this.name});

  final String referralCode = "intern2025";
  final int totalDonations = 5000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.leaderboard),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => LeaderboardPage()));
            },
          ),
          IconButton(
            icon: Icon(Icons.announcement),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => AnnouncementsPage()));
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Welcome, $name!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Referral Code: $referralCode"),
            SizedBox(height: 20),
            Text("Total Donations Raised: ₹$totalDonations", style: TextStyle(fontSize: 20, color: Colors.green[700])),
            SizedBox(height: 30),
            Text("🎁 Rewards", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                RewardCard(title: "Bronze", icon: Icons.emoji_events),
                RewardCard(title: "Silver", icon: Icons.military_tech),
                RewardCard(title: "Gold", icon: Icons.star),
              ],
            )
          ],
        ),
      ),
    );
  }
}
