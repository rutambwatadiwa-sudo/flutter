import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {
  // ignore: unused_field
  static const String _apiKey = 'YOUR_API_KEY';

  static Future<String> sendMessage(String question) async {
    final url = Uri.parse('https://api.openai.com/v1/chat/completions');

    final lowerQuestion = question.toLowerCase();
    final allowedKeywords = [
      'climate', 'environment', 'sustainability',
      'carbon', 'pollution', 'renewable', 'recycle', 'ecosystem'
    ];

    bool isValid = allowedKeywords.any((keyword) => lowerQuestion.contains(keyword));
    if (!isValid) {
      return "Sorry, I only answer questions related to climate, sustainability, and the environment.";
    }

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer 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',
      },
      body: jsonEncode({
        'model': 'gpt-3.5-turbo',
        'messages': [
          {'role': 'system', 'content': 'You are a helpful AI that only answers climate and sustainability questions.'},
          {'role': 'user', 'content': question},
        ],
        'max_tokens': 200,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'].toString();
    } else {
      return "Error: ${response.statusCode}";
    }
  }

  askQuestion(String text) {}
}

//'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'; 