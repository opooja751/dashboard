// ignore_for_file: use_key_in_widget_constructors

import 'package:flutter/material.dart';

class AnnouncementsPage extends StatelessWidget {
  final List<String> announcements = [
    "🎉 New reward tier unlocked!",
    "📢 Campaign deadline extended to 30th Sept.",
    "💡 Tip: Share your referral code on social media.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Announcements")),
      body: ListView.builder(
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.announcement, color: Colors.purple),
            title: Text(announcements[index]),
          );
        },
      ),
    );
  }
}
