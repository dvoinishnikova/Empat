import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class HomeTab extends StatelessWidget {

  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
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

