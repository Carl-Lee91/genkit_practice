import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:genkit_practice/chat/data/genkit_chat_repository.dart';
import 'package:genkit_practice/chat/presentation/cubit/chat_cubit.dart';
import 'package:genkit_practice/chat/presentation/page/chat_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Genkit Chatbot',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => ChatCubit(
          repository: GenkitChatRepository(
            apiKey: dotenv.env['GEMINI_API_KEY'] ?? '',
          ),
        ),
        child: const ChatPage(),
      ),
    );
  }
}
