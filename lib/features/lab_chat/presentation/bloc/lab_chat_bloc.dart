import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/chat_message.dart';
import '../../domain/entities/lab_event.dart';
import '../../domain/usecases/stream_lab_reply.dart';

part 'lab_chat_bloc.freezed.dart';
part 'lab_chat_event.dart';
part 'lab_chat_state.dart';

@lazySingleton
class LabChatBloc extends Bloc<LabChatEvent, LabChatState> {
  LabChatBloc(this._streamReply) : super(_initial) {
    on<LabMessageSent>(_onSent);
    on<LabStepToggled>(_onStepToggled);
    on<LabChatReset>((_, emit) => emit(_initial));
  }

  final StreamLabReply _streamReply;

  static const welcome = ChatMessage(
    id: 'welcome',
    role: ChatRole.lab,
    text: "Hi — I'm the Artificialss lab assistant. I listen first, then sketch a plan. What are you hoping to build or solve?",
    quickReplies: ['I have an idea for a product', 'I run a small business in Costa Rica', 'Something for my school'],
  );

  static final _initial = LabChatState(messages: const [welcome]);

  /// Id of a step checkbox: `<message id>:<milestone>:<step>`.
  static String stepId(String messageId, int milestone, int step) => '$messageId:$milestone:$step';

  Future<void> _onSent(LabMessageSent event, Emitter<LabChatState> emit) async {
    final text = event.text.trim();
    if (text.isEmpty || state.replying) return;

    final n = state.messages.length;
    final user = ChatMessage(id: 'u$n', role: ChatRole.user, text: text);
    var lab = ChatMessage(id: 'l$n', role: ChatRole.lab, streaming: true);
    // Quick replies belong to the latest assistant message only.
    final history = [for (final m in state.messages) m.quickReplies.isEmpty ? m : m.copyWith(quickReplies: const []), user];
    emit(state.copyWith(messages: [...history, lab], replying: true));

    void update() => emit(state.copyWith(messages: [...history, lab]));

    await emit.onEach(
      _streamReply(history),
      onData: (result) => result.fold(
        (failure) {
          lab = lab.copyWith(text: 'Sorry — the lab lost its train of thought. Could you say that again?');
          update();
        },
        (event) {
          lab = switch (event) {
            LabToken(:final text) => lab.copyWith(text: lab.text + text),
            LabRoadmapReady(:final roadmap) => lab.copyWith(roadmap: roadmap),
            LabProductSuggested(:final product) => lab.copyWith(product: product),
            LabQuickReplies(:final replies) => lab.copyWith(quickReplies: replies),
          };
          update();
        },
      ),
    );
    lab = lab.copyWith(streaming: false);
    emit(state.copyWith(messages: [...history, lab], replying: false));
  }

  void _onStepToggled(LabStepToggled event, Emitter<LabChatState> emit) {
    final done = {...state.doneSteps};
    if (!done.remove(event.stepId)) done.add(event.stepId);
    emit(state.copyWith(doneSteps: done));
  }
}
