// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  late final List<Widget> onboardingPages;

  @override
  void initState() {
    super.initState();

    onboardingPages = [
      buildOnboardSlide(
        title: "Welcome to Eco Blanc",
        subtitle:
            "Real-time air, soil & weather. Data straight from the land to your hand.",
        image: "assets/images/the_globe.jpg",
      ),
      buildOnboardSlide(
        title: "Eco News",
        subtitle: "Stay updated with the latest climate news.",
        image: "assets/images/green_and_white.jpg",
      ),
      buildOnboardSlide(
        title: "Eco AI",
        subtitle: "Got a question? Ask our AI.",
        image: "assets/images/AI.png",
      ),
      buildOnboardSlide(
        title: "Carbon Calculator",
        subtitle: "Track your footprint and make greener choices.",
        image: "assets/images/carbon_f.jpg",
      ),
      buildOnboardSlide(
        title: "Take Action",
        subtitle: "Join small actions that make a big impact.",
        image: "assets/images/take_ation.jpg",
      ),
    ];
  }

  static Widget buildOnboardSlide({
    required String title,
    required String subtitle,
    required String image,
  }) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          image,
          fit: BoxFit.cover,
        ),
        Container(color: Colors.black.withOpacity(0.3)),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 8,
                        color: Colors.black54,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _completeOnboarding(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("seenOnboarding", true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, "/auth"); // navigate to auth
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: onboardingPages.length,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
            },
            itemBuilder: (context, index) => onboardingPages[index],
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage != onboardingPages.length - 1)
                  TextButton(
                    onPressed: () => _completeOnboarding(context),
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                          color: Colors.white, fontSize: 20),
                    ),
                  )
                else
                  const SizedBox(width: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingPages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: _currentPage == index ? 20 : 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? Colors.green
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                if (_currentPage == onboardingPages.length - 1)
                  ElevatedButton(
                    onPressed: () => _completeOnboarding(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                    ),
                    child: const Text("Get Started"),
                  )
                else
                  const SizedBox(width: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

