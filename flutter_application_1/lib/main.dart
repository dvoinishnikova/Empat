import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Shop App'),
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  int _cindex = 0;
  int _cartCount = 0;

  late TabController controller;
  late List<Widget> tabs;


  void addToCart() {
    setState(() {
      _cartCount++;
    });
  }

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 3, vsync: this);
    controller.addListener(() {
      if (!controller.indexIsChanging) {
        setState(() => _cindex = controller.index);
      }
    });

    tabs = [
      HomeTab(onBuy: addToCart),
      const ProfilePage(),
      const SettingsPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shop App"),
        actions: [
          CartIcon(cartCount: _cartCount),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.purple),
              child: Text(
                "Menu",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
                controller.animateTo(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
                controller.animateTo(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
                controller.animateTo(2);
              },
            ),
          ],
        ),
      ),

      body: TabBarView(
        controller: controller,
        children: tabs,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _cindex,
        onTap: (index) => controller.animateTo(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}


class CartIcon extends StatelessWidget {
  final int cartCount;

  const CartIcon({super.key, required this.cartCount});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () {},
        ),
        if (cartCount > 0)
          Positioned(
            right: 8,
            top: 8,
            child: CircleAvatar(
              radius: 10,
              backgroundColor: Colors.red,
              child: Text(
                cartCount.toString(),
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}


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


class ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final String image;
  final VoidCallback onBuy;

  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.purple.shade50,
            Colors.white,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade100,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
            child: SizedBox(
              width: 150,
              height: 180,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: ElevatedButton.icon(
                      onPressed: onBuy,
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text("Купити"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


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
