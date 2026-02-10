import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class HomeTab extends StatelessWidget {
  final VoidCallback onBuy;

  const HomeTab({super.key, required this.onBuy});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ProductCard(
          title: "iPhone 17 Pro Max",
          price: "69 000 грн",
          image: "assets/iphone17.png",
          onBuy: onBuy,
        ),
        ProductCard(
          title: "Футболка для програміста",
          price: "500 грн",
          image: "assets/tshirt.jpg",
          onBuy: onBuy,
        ),
        ProductCard(
          title: "Навушники Marshall",
          price: "4 500 грн",
          image: "assets/headphones.jpg",
          onBuy: onBuy,
        ),
        ProductCard(
          title: "Тапочки для програміста",
          price: "1 000 грн",
          image: "assets/slippers.jpg",
          onBuy: onBuy,
        ),
        
      ],
    );
  }
}

