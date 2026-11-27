part of 'lab_chat_bloc.dart';

@freezed
abstract class LabChatState with _$LabChatState {
  const factory LabChatState({
    required List<ChatMessage> messages,
    @Default(false) bool replying,
    @Default(<String>{}) Set<String> doneSteps,
  }) = _LabChatState;
}
