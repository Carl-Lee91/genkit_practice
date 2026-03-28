enum ChatRole { user, assistant }

class ChatMessage {
  final String text;
  final ChatRole role;
  final DateTime createdAt;

  const ChatMessage({
    required this.text,
    required this.role,
    required this.createdAt,
  });

  factory ChatMessage.user(String text) => ChatMessage(
        text: text,
        role: ChatRole.user,
        createdAt: DateTime.now(),
      );

  factory ChatMessage.assistant(String text) => ChatMessage(
        text: text,
        role: ChatRole.assistant,
        createdAt: DateTime.now(),
      );
}
