import 'package:chatbot_rag/core/models.dart';
import 'package:flutter/material.dart';

import 'chat_repository.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository repository;
  final List<ChatMessage> messages = [];
  bool isLoading = false;

  ChatController(this.repository);

  Future<void> sendMessage(String text) async {
    messages.add(ChatMessage(text: text, isUser: true));
    isLoading = true;
    notifyListeners();

    try {
      final response = await repository.sendMessage(text);
      messages.add(ChatMessage(text: response, isUser: false));
    } catch (e) {
      messages.add(ChatMessage(text: 'Error: $e', isUser: false));
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
