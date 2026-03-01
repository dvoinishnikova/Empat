import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  final String title;
  final String price;
  final String image;

  const ProductPage({
    super.key,
    required this.title,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: 40.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(image, height: 250, fit: BoxFit.cover),
              const SizedBox(height: 20),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                price,
                style: const TextStyle(fontSize: 20, color: Colors.deepPurple),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, 'Куплено: $title');
                },
                child: const Text("Купити"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
