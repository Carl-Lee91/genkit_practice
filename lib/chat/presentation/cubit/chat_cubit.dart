import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:genkit_practice/chat/domain/chat_message.dart';
import 'package:genkit_practice/chat/domain/chat_repository.dart';

part 'chat_cubit.freezed.dart';
part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _repository;

  ChatCubit({required ChatRepository repository})
      : _repository = repository,
        super(const ChatState.initial());

  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    final userMessage = ChatMessage.user(message);
    final currentMessages = state.messages;
    final updatedMessages = [...currentMessages, userMessage];

    emit(ChatState.loading(messages: updatedMessages));

    try {
      final response = await _repository.sendMessage(
        message: message,
        history: currentMessages,
      );

      final assistantMessage = ChatMessage.assistant(response);
      emit(ChatState.loaded(
        messages: [...updatedMessages, assistantMessage],
      ));
    } catch (e) {
      emit(ChatState.error(
        messages: updatedMessages,
        errorMessage: e.toString(),
      ));
    }
  }
}
