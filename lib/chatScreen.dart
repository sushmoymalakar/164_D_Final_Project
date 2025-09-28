import 'dart:convert';

import 'package:aidoctor/ChatService.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // LIST declare
  List<Map<String, Object>> chatHistory = [
    {"content": "You are a helpful assistant", "role": "system"},
  ];
  ChatService chatService = ChatService();

  // api call
  askDeepSeek() async {
    //input text clearing

    var inputText = textEditingController.text;
    chatHistory.add({"role": "user", "content": inputText});
    messages.insert(
      0,
      ChatMessage(user: user, createdAt: DateTime.now(), text: inputText),
    );
    setState(() {
      messages;
    });
    textEditingController.clear();

    results = await chatService.askDeepSeek(chatHistory);
    chatHistory.add({"role": "assistant", "content": results});

    messages.insert(
      0,
      ChatMessage(user: userDS, createdAt: DateTime.now(), text: results),
    );
    setState(() {
      messages;
    });
    if (isTTSEnabled) {
      flutterTts.speak(results);
    }
  }

  //value of a text field
  TextEditingController textEditingController = TextEditingController();

  // response of deepseek model
  var results = "Result to be shown here...";

  // Users
  ChatUser user = ChatUser(id: '1', firstName: 'Chandler', lastName: 'Bing');
  ChatUser userDS = ChatUser(id: '2', firstName: 'AI', lastName: 'Doctor');
  List<ChatMessage> messages = <ChatMessage>[];

  FlutterTts flutterTts = FlutterTts();
  bool isTTSEnabled = true;

  // language
  exploreTTS() async {
    List<dynamic> languages = await flutterTts.getLanguages;
    languages.forEach((language) {
      print("Language: " + language);
    });
    if (await flutterTts.isLanguageAvailable("en-US")) {
      flutterTts.setLanguage("en-IN");
    }

    List<dynamic> voices = await flutterTts.getVoices;
    voices.forEach((voice) {
      print("voices: " + voice.toString());
    });
    flutterTts.setVoice({"name": "Microsoft Priya Online", "locale": "en-IN"});
  }

  @override
  void initState() {
    super.initState();
    exploreTTS();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("AI Doctor", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              if (isTTSEnabled) {
                isTTSEnabled = false;
                flutterTts.stop();
              } else {
                isTTSEnabled = true;
              }
              setState(() {
                isTTSEnabled;
              });
            },
            icon: Icon(
              isTTSEnabled
                  ? Icons.record_voice_over_rounded
                  : Icons.voice_over_off_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: DashChat(
              currentUser: user,
              onSend: (e) {},
              messages: messages,
              readOnly: true,
            ),
          ),
          Card(
            color: Colors.white,
            margin: EdgeInsets.all(15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textEditingController,
                      decoration: InputDecoration(
                        hintText: "Write Here...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    // onPressed: () {
                    //   askDeepSeek();
                    // },
                    onPressed: () async => await askDeepSeek(),
                    icon: Icon(Icons.send_rounded, color: Colors.purple),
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
