import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Game',
      home: const GamePage(title: 'Mini Game'),
    );
  }
}

mixin PlayerAttack {
  int bonusAttack = 0;

  void gainBonus(int amount) {
    bonusAttack += amount;
  }

  int totalAttack(int baseAttack) => baseAttack + bonusAttack;
}

class Player with PlayerAttack {
  String name;
  int hp;
  int attack;

  Player([String? playerName]): 
    name = playerName??'🧙 Hero',
    hp = 100,
    attack = 20 {
      assert(hp > 0, 'Player must have HP > 0');
      assert(attack > 0, 'Attack must be positive');
  }
}

class Enemy {
  String type;
  int hp;

  Enemy(this.type, this.hp);

  factory Enemy.random() {
    var list = [
      Enemy('👺 Goblin', 30),
      Enemy('🧟 Zombie', 60),
      Enemy('💀 Skeleton', 25),
    ];
    return list[Random().nextInt(list.length)];
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key, required this.title});

  final String title;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  Player player = Player();
  Enemy enemy = Enemy.random();

  List<String> inventory = [];
  Set<String> defeated = {};
  Map<String, int> loot = {};

  void attack() {
    int total = 0;
    var hit = (int dmg) {
      total += dmg; 
      return dmg;
    };

    setState(() {
      int damage = player.totalAttack(player.attack);
      enemy.hp -= hit(damage);
      if (enemy.hp <= 0) {
        defeated.add(enemy.type);
        loot[enemy.type] = (loot[enemy.type] ?? 0) + 1;
        player.gainBonus(5);
        enemy = Enemy.random();
      }
    });
  }

  void addItem([String item = '🧪 Potion']) {
    setState(() => inventory.add(item));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mini Game')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Player: ${player.name} | HP: ${player.hp} | Bonus Attack: ${player.bonusAttack}'),
            Text('👾 Enemy: ${enemy.type} | HP: ${enemy.hp}'),
            ElevatedButton(onPressed: attack, child: const Text('Attack')),
            ElevatedButton(onPressed: () => addItem(), child: const Text('Add Item')),
            Text('🎒 Inventory: $inventory'),
            Text('🏆 Defeated: $defeated'),
            Text('💰 Loot: $loot'),
          ],
        ),
      ),
    );
  }
}