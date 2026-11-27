import 'package:artificialss_flutter_demo/features/lab_chat/data/datasources/lab_data_source.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/data/datasources/lab_engine.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/data/repositories/lab_repository_impl.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/entities/chat_message.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/entities/lab_event.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/usecases/stream_lab_reply.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/presentation/bloc/lab_chat_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

class _InstantDataSource implements LabDataSource {
  @override
  Stream<LabEvent> reply(List<ChatMessage> history) => const LabEngine(timing: LabTiming.instant).reply(history);
}

class _BrokenDataSource implements LabDataSource {
  @override
  Stream<LabEvent> reply(List<ChatMessage> history) => Stream.error(StateError('model offline'));
}

LabChatBloc bloc(LabDataSource ds) => LabChatBloc(StreamLabReply(LabRepositoryImpl(ds)));

void main() {
  test('starts with the welcome message and quick replies', () {
    final b = bloc(_InstantDataSource());
    expect(b.state.messages.single.text, contains('lab assistant'));
    expect(b.state.messages.single.quickReplies, isNotEmpty);
  });

  test('a two-turn conversation ends with a roadmap and clears old quick replies', () async {
    final b = bloc(_InstantDataSource());
    b.add(const LabMessageSent('I have an idea for a product'));
    await b.stream.firstWhere((s) => !s.replying && s.messages.length == 3);
    b.add(const LabMessageSent('A software build'));
    final done = await b.stream.firstWhere((s) => !s.replying && s.messages.length == 5);

    final reply = done.messages.last;
    expect(reply.roadmap, isNotNull);
    expect(reply.streaming, isFalse);
    // Only the latest assistant message keeps its quick replies.
    expect(done.messages.take(4).every((m) => m.quickReplies.isEmpty), isTrue);
  });

  test('ignores a send while the lab is still replying', () async {
    final b = bloc(_InstantDataSource());
    b.add(const LabMessageSent('first'));
    b.add(const LabMessageSent('second, sent too early'));
    final done = await b.stream.firstWhere((s) => !s.replying && s.messages.length >= 3);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(b.state.messages.where((m) => m.role == ChatRole.user), hasLength(1));
    expect(done.messages.length, 3);
  });

  blocTest<LabChatBloc, LabChatState>(
    'toggling a step marks it done, toggling again clears it',
    build: () => bloc(_InstantDataSource()),
    act: (b) => b
      ..add(const LabStepToggled('l1:0:0'))
      ..add(const LabStepToggled('l1:0:0')),
    expect: () => [
      isA<LabChatState>().having((s) => s.doneSteps, 'done', {'l1:0:0'}),
      isA<LabChatState>().having((s) => s.doneSteps, 'done', isEmpty),
    ],
  );

  test('a failing model surfaces a friendly message instead of crashing', () async {
    final b = bloc(_BrokenDataSource());
    b.add(const LabMessageSent('hello'));
    final done = await b.stream.firstWhere((s) => !s.replying && s.messages.length == 3);
    expect(done.messages.last.text, contains('lost its train of thought'));
  });
}
