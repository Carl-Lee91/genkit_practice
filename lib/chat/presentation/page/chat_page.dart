import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:genkit_practice/chat/presentation/cubit/chat_cubit.dart';
import 'package:genkit_practice/chat/presentation/widgets/chat_input_field.dart';
import 'package:genkit_practice/chat/presentation/widgets/chat_message_bubble.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Genkit 챗봇'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatCubit, ChatState>(
              builder: (context, state) {
                if (state.messages.isEmpty) {
                  return const Center(
                    child: Text('대화를 시작해보세요!'),
                  );
                }

                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message =
                        state.messages[state.messages.length - 1 - index];
                    return ChatMessageBubble(message: message);
                  },
                );
              },
            ),
          ),
          BlocConsumer<ChatCubit, ChatState>(
            listener: (context, state) {
              if (state is ChatError && state.errorMessage.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('오류: ${state.errorMessage}')),
                );
              }
            },
            builder: (context, state) {
              return ChatInputField(
                isLoading: state is ChatLoading,
                onSend: (message) {
                  context.read<ChatCubit>().sendMessage(message);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
