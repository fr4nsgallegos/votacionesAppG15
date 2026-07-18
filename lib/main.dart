import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:votacionesappg15/firebase_options.dart';
import 'package:votacionesappg15/pages/auth_gate.dart';
import 'package:votacionesappg15/pages/home_page.dart';
import 'package:votacionesappg15/services/notification_service.dart';

void main() async {
  await WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.initMessaging();
  runApp(MaterialApp(home: AuthGate()));
}
