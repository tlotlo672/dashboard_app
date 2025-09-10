import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginPage extends StatefulWidget {
  final void Function(String role) onLoginSuccess;
  const LoginPage({super.key, required this.onLoginSuccess});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthService _auth = AuthService();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? error;

  void _login() async {
    try {
      final user = await _auth.signIn(
        emailCtrl.text.trim(),
        passCtrl.text.trim(),
      );
      if (user != null) {
        final role = await _auth.getUserRole(user.uid);
        if (role != null) {
          widget.onLoginSuccess(role);
        } else {
          setState(() => error = "No role assigned!");
        }
      }
    } catch (e) {
      setState(() => error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(32),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Business Owner Login", style: Theme.of(context).textTheme.titleLarge),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email")),
                TextField(
                  controller: passCtrl,
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true,
                ),
                if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: _login, child: const Text("Login")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}