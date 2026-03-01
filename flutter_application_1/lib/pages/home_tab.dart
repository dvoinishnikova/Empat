import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'profile_page.dart';

class HomeTab extends StatelessWidget {

  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfilePage(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Colors.deepPurple, Colors.purpleAccent],
              ),
            ),
            child: Row(
              children: const [
                Icon(Icons.local_fire_department, color: Colors.white, size: 40),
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