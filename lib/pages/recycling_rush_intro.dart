import 'package:flutter/material.dart';
import 'recycling_rush_game.dart';

class RecyclingRushIntro extends StatefulWidget {
  const RecyclingRushIntro({super.key});

  @override
  State<RecyclingRushIntro> createState() => _RecyclingRushIntroState();
}

class _RecyclingRushIntroState extends State<RecyclingRushIntro> {
  final List<Map<String, dynamic>> trashInfo = [
    
    {'trash': 'assets/images/plastic.jpg', 'label': 'Plastic', 'bin': 'Yellow Bin'},
    {'trash': 'assets/images/glass.jpg', 'label': 'Glass', 'bin': 'Green Bin'},
    {'trash': 'assets/images/organic.jpg', 'label': 'Organic', 'bin': 'Brown Bin'},
    {'trash': 'assets/images/ewaste.jpg', 'label': 'E-Waste', 'bin': 'Red Bin'},
    {'trash': 'assets/images/metal.jpg', 'label': 'Metal', 'bin': 'Grey Bin'},
  ];

  int? movingIndex;
  double topPosition = 0;
  double leftPosition = 0;
  bool showAnimation = false;

  void animateTrash(int index) {
    setState(() {
      movingIndex = index;
      showAnimation = true;
      topPosition = 50; // target position (can adjust)
      leftPosition = 200; // target position (simulate bin location)
    });

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        showAnimation = false;
        movingIndex = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "♻️ Recycling Rush",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                "Tap a trash item to see which bin it goes into:",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Stack(
                  children: [
                    ListView.builder(
                      itemCount: trashInfo.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: GestureDetector(
                            onTap: () => animateTrash(index),
                            child: Row(
                              children: [
                                Image.asset(
                                  trashInfo[index]['trash']!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(width: 16),
                                Text(
                                  trashInfo[index]['label']!,
                                  style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    if (movingIndex != null && showAnimation)
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOut,
                        top: topPosition,
                        left: leftPosition,
                        child: Image.asset(
                          trashInfo[movingIndex!]['trash']!,
                          width: 50,
                          height: 50,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const RecyclingRushGame()),
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Start Game"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
