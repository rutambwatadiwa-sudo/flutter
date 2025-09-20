// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../l10n/app_strings.dart';

class NovaBotPage extends StatefulWidget {
  final String locale;
  final String userName;

  const NovaBotPage({super.key, required this.locale, this.userName = "User"});

  @override
  State<NovaBotPage> createState() => _NovaBotPageState();
}

class _NovaBotPageState extends State<NovaBotPage>
    with SingleTickerProviderStateMixin {
  late AppStrings strings;
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    strings = AppStrings(widget.locale);

    _animationController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  }

  Future<String> _askAI(String question) async {
    await Future.delayed(const Duration(seconds: 1));
    return kIsWeb ? strings.getString("novaTyping") : "AI Response";
  }

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add({"sender": "user", "text": text});
      _messages.add({"sender": "bot", "text": strings.getString("novaTyping")});
    });

    _controller.clear();
    String aiResponse = await _askAI(text);

    setState(() {
      _messages.removeLast();
      _messages.add({"sender": "bot", "text": aiResponse});
    });
  }

  Widget _buildMessage(Map<String, String> message, int index) {
    bool isUser = message["sender"] == "user";
    return SlideTransition(
      position: Tween<Offset>(
              begin: const Offset(0, 0.5), end: Offset.zero)
          .animate(CurvedAnimation(
              parent: _animationController,
              curve: Interval((index + 1) * 0.05, 1.0, curve: Curves.easeOut))),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
            color: isUser ? Colors.green[400] : Colors.green[100]!.withOpacity(0.5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message["text"] ?? "",
            style: TextStyle(color: isUser ? Colors.white : Colors.green[900]),
          ),
        ),
      ),
    );
  }

  Widget _topicButton(String text) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        onPressed: () => _sendMessage(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green[400],
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          elevation: 5,
          shadowColor: Colors.green[200],
        ),
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _animationController.forward();

    return Scaffold(
      backgroundColor: Colors.green[50],
      body: SafeArea(
        child: Column(
          children: [
            // Top greeting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                children: [
                  Text(
                    "${strings.getString("hello")} ${widget.userName},",
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    strings.getString("intro"),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.green[700], fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Messages list
            Expanded(
              child: ListView.builder(
                reverse: true,
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[_messages.length - 1 - index];
                  return _buildMessage(message, index);
                },
              ),
            ),

            // Topic buttons carousel
            SizedBox(
              height: 60,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _topicButton(strings.getString("topicSustainability")),
                  _topicButton(strings.getString("topicClimate")),
                  _topicButton(strings.getString("topicPollution")),
                  _topicButton(strings.getString("topicRecycling")),
                  _topicButton(strings.getString("topicCarbon")),
                  _topicButton(strings.getString("topicEcosystem")),
                ],
              ),
            ),

            // Input field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              color: Colors.green[200]!.withOpacity(0.4),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(color: Colors.green),
                      decoration: InputDecoration(
                        hintText: strings.getString("askAnything"),
                        hintStyle: TextStyle(color: Colors.green[700]),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (value) => _sendMessage(value),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: Colors.green[800]),
                    onPressed: () => _sendMessage(_controller.text),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


