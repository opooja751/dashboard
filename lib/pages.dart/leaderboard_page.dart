// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';

class LeaderboardPage extends StatelessWidget {
  final List<Map<String, dynamic>> leaderboard = [
    {"name": "Aarav", "score": 8000},
    {"name": "Diya", "score": 7500},
    {"name": "Pooja", "score": 6000},
    {"name": "Ravi", "score": 5500},
    {"name": "Sara", "score": 5000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Leaderboard")),
      body: ListView.builder(
        itemCount: leaderboard.length,
        itemBuilder: (context, index) {
          final user = leaderboard[index];
          return ListTile(
            leading: CircleAvatar(child: Text("${index + 1}")),
            title: Text(user['name']),
            trailing: Text("₹${user['score']}"),
          );
        },
      ),
    );
  }
}
