import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.notifications),
          title: Text("Notifications"),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.lock),
          title: Text("Privacy"),
        ),
      ],
    );
  }
}
