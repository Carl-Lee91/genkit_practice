import 'package:genkit/genkit.dart';
import 'package:genkit_google_genai/genkit_google_genai.dart';
import 'package:genkit_practice/chat/domain/chat_message.dart';
import 'package:genkit_practice/chat/domain/chat_repository.dart';

class GenkitChatRepository implements ChatRepository {
  late final Genkit _ai;

  GenkitChatRepository({required String apiKey}) {
    _ai = Genkit(
      plugins: [googleAI(apiKey: apiKey)],
    );
  }

  @override
  Future<String> sendMessage({
    required String message,
    required List<ChatMessage> history,
  }) async {
    final messages = history.map((msg) {
      final role = msg.role == ChatRole.user ? Role.user : Role.model;
      return Message(
        role: role,
        content: [TextPart(text: msg.text)],
      );
    }).toList();

    final response = await _ai.generate(
      model: googleAI.gemini('gemini-2.5-flash'),
      messages: [
        Message(
          role: Role.system,
          content: [
            TextPart(text: '당신은 친절하고 도움이 되는 AI 어시스턴트입니다. 한국어로 대답해주세요.'),
          ],
        ),
        ...messages,
      ],
      prompt: message,
    );

    return response.text;
  }
}
