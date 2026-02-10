import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SizedBox(height: 40),
        CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
        SizedBox(height: 12),
        Text("User Name", style: TextStyle(fontSize: 20)),
        SizedBox(height: 4),
        Text("user@email.com"),
      ],
    );
  }
}