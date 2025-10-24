import 'package:chatbot_rag/core/api_client.dart';
import 'package:chatbot_rag/core/features/widgets/input_bar.dart';
import 'package:chatbot_rag/core/features/widgets/message_bubble.dart';
import 'package:chatbot_rag/core/features/widgets/typing_indicator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'chat_controller.dart';
import 'chat_repository.dart';




class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChatController(
        ChatRepository(ApiClient(baseUrl: "http://10.0.2.2:8000")),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Chatbot")),
        body: Consumer<ChatController>(
          builder: (context, controller, _) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: controller.messages.length,
                    itemBuilder: (context, index) {
                      final msg = controller.messages[index];
                      return MessageBubble(message: msg);
                    },
                  ),
                ),
                if (controller.isLoading) const TypingIndicator(),
                InputBar(onSend: controller.sendMessage),
              ],
            );
          },
        ),
      ),
    );
  }
}
