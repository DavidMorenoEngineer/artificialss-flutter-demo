part of 'lab_chat_bloc.dart';

sealed class LabChatEvent {
  const LabChatEvent();
}

final class LabMessageSent extends LabChatEvent {
  const LabMessageSent(this.text);
  final String text;
}

final class LabStepToggled extends LabChatEvent {
  const LabStepToggled(this.stepId);
  final String stepId;
}

final class LabChatReset extends LabChatEvent {
  const LabChatReset();
}
