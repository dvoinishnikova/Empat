import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'profile_page.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> moveAnimation;
  late Animation<Color?> colorAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    moveAnimation = Tween<double>(begin: 0, end: 15).animate(controller);

    colorAnimation = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.red, end: Colors.orange),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.orange, end: Colors.yellow),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.yellow, end: Colors.green),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.green, end: Colors.blue),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.blue, end: Colors.purple),
        weight: 1,
      ),
    ]).animate(controller);

    controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget animatedBanner(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -moveAnimation.value),
          child: Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  colorAnimation.value ?? Colors.deepPurple,
                  Colors.purpleAccent,
                ],
              ),
            ),
            child: Row(
              children: const [
                Icon(
                  Icons.local_fire_department,
                  color: Colors.white,
                  size: 40,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Text(
                    "🔥 Спеціальна пропозиція!\nПеревір свій профіль та отримай знижку!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          },
          child: animatedBanner(context),
        ),
        ProductCard(
          title: "iPhone 17 Pro Max",
          price: "69 000 грн",
          image: "assets/iphone17.png",
        ),
        ProductCard(
          title: "Футболка для програміста",
          price: "500 грн",
          image: "assets/tshirt.jpg",
        ),
        ProductCard(
          title: "Навушники Marshall",
          price: "4 500 грн",
          image: "assets/headphones.jpg",
        ),
        ProductCard(
          title: "Тапочки для програміста",
          price: "1 000 грн",
          image: "assets/slippers.jpg",
        ),
      ],
    );
  }
}
