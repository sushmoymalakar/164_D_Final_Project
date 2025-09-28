import 'dart:convert';

import 'package:http/http.dart';

class ChatService {
  askDeepSeek(List<Map<String, Object>> chatHistory) async {
    //input text clearing

    final response = await post(
      Uri.parse("https://api.deepseek.com/chat/completions"),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization':
            'Bearer sk-553d954b83b14b36bf150f1433522f9f', // api key
      },
      body: jsonEncode({"model": "deepseek-reasoner", "messages": chatHistory}),
    );
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(utf8.decode(response.bodyBytes));
      return jsonData['choices'][0]['message']['content'];
    } else {
      return "There is an error in the response";
    }
  }
}
