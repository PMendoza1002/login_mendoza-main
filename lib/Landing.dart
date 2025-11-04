import 'package:flutter/material.dart';

class LandingPage extends StatelessWidget {

  final String username;
  final String password;
  const LandingPage({super.key, required this.username, required this.password});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mendoza Activity 4 - Landing Page'),
      ),
      body: Center(
          child: Column(mainAxisAlignment: 
          MainAxisAlignment.center, 
          children: [
            Text("user: $username", style: TextStyle(fontSize: 30)),
            SizedBox(height: 30),
            Text("pass: $password", style: TextStyle(fontSize: 30)),
            SizedBox(height: 30),
            ElevatedButton(onPressed: () => Navigator.pop(context),
              child: Text("Logout"))
          ],
          ),
      ),
    );
  }
}