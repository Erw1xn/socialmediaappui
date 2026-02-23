// lib/notifications_screen.dart

import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        children: const [
          // Example of a notification list tile
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person_add, color: Colors.white),
            ),
            title: Text('New Follower'),
            subtitle: Text('Charlie started following you.'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.red,
              child: Icon(Icons.favorite, color: Colors.white),
            ),
            title: Text('New Like'),
            subtitle: Text('Alice liked your photo.'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.green,
              child: Icon(Icons.comment, color: Colors.white),
            ),
            title: Text('New Comment'),
            subtitle: Text('Bob commented: "Great shot!"'),
          ),
        ],
      ),
    );
  }
}
