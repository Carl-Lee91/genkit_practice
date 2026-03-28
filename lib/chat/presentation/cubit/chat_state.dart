part of 'chat_cubit.dart';

@freezed
abstract class ChatState with _$ChatState {
  const factory ChatState.initial({
    @Default([]) List<ChatMessage> messages,
  }) = ChatInitial;

  const factory ChatState.loading({
    @Default([]) List<ChatMessage> messages,
  }) = ChatLoading;

  const factory ChatState.loaded({
    @Default([]) List<ChatMessage> messages,
  }) = ChatLoaded;

  const factory ChatState.error({
    @Default([]) List<ChatMessage> messages,
    @Default('') String errorMessage,
  }) = ChatError;
}
