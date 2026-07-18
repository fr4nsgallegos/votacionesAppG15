import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:votacionesappg15/services/notification_service.dart';

class HomePage extends StatelessWidget {
  User user;
  HomePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.logout),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(user.displayName.toString()),
            ElevatedButton(
              onPressed: () async {
                await NotificationService.initMessaging();
              },
              child: Text("get token"),
            ),
          ],
        ),
      ),
    );
  }
}
