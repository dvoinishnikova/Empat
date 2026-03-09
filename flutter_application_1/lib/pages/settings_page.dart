import 'package:flutter/material.dart';
import '../providers/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  
  late AnimationController controller;
  late List<Animation<double>> barAnimations;
  late List<Animation<Color?>> colorAnimations;

  final List<double> factors = [0.5, 0.8, 1.0, 0.6, 1.2];

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    barAnimations = factors.map((factor) {
      return Tween<double>(begin: 20, end: 120 * factor).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeInOut),
      );
    }).toList();

    colorAnimations = List.generate(factors.length, (index) {
      return ColorTween(begin: Colors.orange, end: Colors.purple).animate(controller);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget animatedChart() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Container(
        height: 150,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(height: 2, color: Colors.grey),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(factors.length, (index) {
                return AnimatedBuilder(
                  animation: controller,
                  builder: (context, child) {
                    return Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: 50,
                        height: barAnimations[index].value,
                        color: colorAnimations[index].value,
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: Icon(Icons.notifications),
          title: Text("Notifications"),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.lock),
          title: Text("Privacy"),
        ),
        Divider(),
        
        Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return SwitchListTile(
              title: const Text("Theme"),
              value: themeProvider.darkTheme,
              onChanged: (bool value) {
                themeProvider.darkTheme = value;
              },
              secondary: const Icon(Icons.brightness_6),
            );
          },
        ),
        animatedChart(),
      ],
    );
  }

  
}