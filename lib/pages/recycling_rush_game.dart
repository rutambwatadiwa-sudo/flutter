// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dart:async';
import 'dart:math';

class RecyclingRushGame extends StatefulWidget {
  const RecyclingRushGame({super.key});

  @override
  State<RecyclingRushGame> createState() => _RecyclingRushGameState();
}

class _RecyclingRushGameState extends State<RecyclingRushGame> {
  final List<Map<String, dynamic>> trashItems = [
    
    {'type': 'plastic', 'color': Colors.yellow, 'mascot': '🐬'},
    {'type': 'glass', 'color': Colors.green, 'mascot': '🦎'},
    {'type': 'organic', 'color': Colors.brown, 'mascot': '🦛'},
    {'type': 'metal', 'color': Colors.grey, 'mascot': '🦏'},
    {'type': 'ewaste', 'color': Colors.red, 'mascot': '🧠'},
  ];

  late Map<String, Color> binColors;
  int score = 0;
  int timeLeft = 60;
  int level = 1;
  String mascot = '';
  bool showMascot = false;
  Timer? gameTimer;
  Timer? difficultyTimer;
  double trashSpeed = 1.0;
  final AudioPlayer sfxPlayer = AudioPlayer();
  final AudioPlayer bgPlayer = AudioPlayer();

  
  late Map<String, dynamic> currentTrash;

  @override
  void initState() {
    super.initState();
    binColors = {
      
      'plastic': Colors.yellow,
      'glass': Colors.green,
      'organic': Colors.brown,
      'metal': Colors.grey,
      'ewaste': Colors.red,
    };
    currentTrash = getRandomTrash();
    
    startTimer();
    
  }

  void startTimer() {
    gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        timeLeft--;
      });
      if (timeLeft <= 0) {
        timer.cancel();
        saveHighScore();
        showGameOver();
      }
    });

    // Difficulty increases every 15 seconds
    difficultyTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      setState(() {
        level++;
        trashSpeed += 0.5;
      });
    });
  }

  

  void playSound(String type) async {
    await sfxPlayer.play(AssetSource('sounds/$type.mp3'));
  }

  void saveHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    int highScore = prefs.getInt('highScore') ?? 0;
    if (score > highScore) {
      await prefs.setInt('highScore', score);
    }
  }

  void showGameOver() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Game Over"),
        content: Text("Your score: $score\nLevel reached: $level"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Back to previous screen
            },
            child: const Text("Back"),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> getRandomTrash() {
    final rand = Random();
    return trashItems[rand.nextInt(trashItems.length)];
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    difficultyTimer?.cancel();
    bgPlayer.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: const Text('Recycling Rush'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            gameTimer?.cancel();
            difficultyTimer?.cancel();
            bgPlayer.stop();
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("Score: $score", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("Time: $timeLeft", style: const TextStyle(fontSize: 20)),
              Text("Level: $level", style: const TextStyle(fontSize: 20)),
            ],
          ),
          const SizedBox(height: 20),
          AnimatedOpacity(
            opacity: showMascot ? 1 : 0,
            duration: const Duration(milliseconds: 300),
            child: Text(mascot, style: const TextStyle(fontSize: 48)),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Center(
              child: Draggable<String>(
                data: currentTrash['type'],
                feedback: TrashIcon(trash: currentTrash, isDragging: true),
                childWhenDragging: const SizedBox(height: 80),
                child: TrashIcon(trash: currentTrash),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: binColors.keys.map((type) {
                return DragTarget<String>(
                  builder: (context, candidateData, rejectedData) {
                    return BinWidget(
                      color: binColors[type]!,
                      label: type.toUpperCase(),
                      highlight: candidateData.isNotEmpty,
                    );
                  },
                  onAccept: (receivedType) {
                    final correct = receivedType == type;
                    setState(() {
                      score += correct ? 10 : -5;
                      mascot = trashItems.firstWhere((t) => t['type'] == receivedType)['mascot'];
                      showMascot = true;
                      currentTrash = getRandomTrash(); // Next trash
                    });
                    playSound(correct ? 'correct' : 'wrong');
                    Future.delayed(const Duration(seconds: 1), () {
                      setState(() => showMascot = false);
                    });
                  },
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class TrashIcon extends StatelessWidget {
  final Map<String, dynamic> trash;
  final bool isDragging;

  const TrashIcon({required this.trash, this.isDragging = false, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isDragging ? 60 : 80,
      height: isDragging ? 60 : 80,
      child: Image.asset(
        'assets/images/${trash['type']}.jpg',
        fit: BoxFit.contain,
      ),
    );
  }
}

class BinWidget extends StatelessWidget {
  final Color color;
  final String label;
  final bool highlight;

  const BinWidget({
    required this.color,
    required this.label,
    this.highlight = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: highlight ? color.withOpacity(0.8) : color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}


