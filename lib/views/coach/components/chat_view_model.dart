import 'package:flutter/material.dart';

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class ChatViewModel extends ChangeNotifier {
  final List<ChatMessage> _messages = [
    ChatMessage(text: "Hey there! I'm your AI coach. How can I help today?", isUser: false),
  ];

  List<ChatMessage> get messages => List.unmodifiable(_messages);

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    _messages.add(ChatMessage(text: text, isUser: true));
    notifyListeners();

    // Simulate AI reply
    Future.delayed(const Duration(milliseconds: 600), () {
      _messages.add(ChatMessage(text: "This is a mock chat (AI not added)", isUser: false));
      notifyListeners();
    });
  }
}
