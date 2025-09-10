import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'dashboard/login_page.dart';
import 'dashboard/dashboard_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const DashboardApp());
}

class DashboardApp extends StatefulWidget {
  const DashboardApp({super.key});

  @override
  State<DashboardApp> createState() => _DashboardAppState();
}

class _DashboardAppState extends State<DashboardApp> {
  String? role;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Client Dashboard',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: role == null
          ? LoginPage(onLoginSuccess: (r) {
              if (r == "admin") {
                setState(() => role = r);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Access denied. Customers cannot log in here.")),
                );
              }
            })
          : DashboardPage(),
    );
  }
}