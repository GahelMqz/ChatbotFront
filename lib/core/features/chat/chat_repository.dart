import 'package:chatbot_rag/core/api_client.dart';

class ChatRepository {
  final ApiClient apiClient;

  ChatRepository(this.apiClient);

  Future<String> sendMessage(String message) {
    return apiClient.sendMessage(message);
  }
}
