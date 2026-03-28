import 'package:genkit_practice/chat/domain/chat_message.dart';

abstract class ChatRepository {
  Future<String> sendMessage({
    required String message,
    required List<ChatMessage> history,
  });
}
