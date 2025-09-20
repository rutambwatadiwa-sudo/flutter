// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'recycling_rush_intro.dart';

class GameHubPage extends StatelessWidget {
  const GameHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    final games = [
      {
        'title': 'Recycling Rush',
        'icon': Icons.recycling,
        'color': Colors.green,
        'route': const RecyclingRushIntro(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eco Blanc Games'),
        backgroundColor: Colors.green[700],
      ),
      backgroundColor: Colors.green[50],
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: games.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.9,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final game = games[index];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => game['route'] as Widget),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: game['color'] as Color,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(game['icon'] as IconData, size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    game['title'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

