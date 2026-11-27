import 'package:artificialss_flutter_demo/features/lab_chat/data/datasources/lab_engine.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/entities/chat_message.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/entities/lab_event.dart';
import 'package:artificialss_flutter_demo/features/lab_chat/domain/entities/project_roadmap.dart';
import 'package:flutter_test/flutter_test.dart';

const _engine = LabEngine(timing: LabTiming.instant);

ChatMessage user(String text) => ChatMessage(id: text, role: ChatRole.user, text: text);

Future<List<LabEvent>> run(List<ChatMessage> history) => _engine.reply(history).toList();

String textOf(List<LabEvent> events) => events.whereType<LabToken>().map((t) => t.text).join();

void main() {
  test('listens first: asks what kind of help is needed, no roadmap yet', () async {
    final events = await run([user('I have an idea for a product')]);
    expect(events.whereType<LabRoadmapReady>(), isEmpty);
    expect(textOf(events), contains('which kind of help fits best'));
    expect(
      events.whereType<LabQuickReplies>().single.replies,
      containsAll(['A software build', 'Legal advisory', 'AI training']),
    );
  });

  test('after the need is known it draws a personalised project roadmap', () async {
    final events = await run([user('I have an idea for a product'), user('A software build')]);
    final roadmap = events.whereType<LabRoadmapReady>().single.roadmap;
    expect(roadmap.track, 'Software build');
    expect(roadmap.milestones, hasLength(4));
    expect(roadmap.milestones.first.title, 'Discovery');
    expect(roadmap.goal, 'I have an idea for a product');
    // Sentences streamed around the roadmap stay separated by a space.
    expect(textOf(events), contains('tick off. Tap a milestone'));
  });

  test('skips the question when the first message already names the need', () async {
    final events = await run([user('I want to modernize our legacy Android app')]);
    final roadmap = events.whereType<LabRoadmapReady>().single.roadmap;
    expect(roadmap.track, 'Software build');
    // Existing system -> modernization roadmap.
    expect(roadmap.milestones.first.title, 'Audit');
  });

  test('personalises legal work: residency vs. business', () async {
    final residency = (await run([user("I'm moving to Costa Rica and need residency")]))
        .whereType<LabRoadmapReady>()
        .single
        .roadmap;
    expect(residency.milestones.first.title, 'Pick your pathway');
    final business = (await run([user('I need a lawyer to review a contract')])).whereType<LabRoadmapReady>().single.roadmap;
    expect(business.milestones.first.title, 'Scope the matter');
  });

  test('classifies every clarifying quick reply', () {
    for (final reply in LabEngine.clarifyingReplies) {
      expect(LabEngine.needOf(reply.toLowerCase()), isNotNull, reason: reply);
    }
  });

  test('follow-ups: product suggestion, step 1 and cost', () async {
    const roadmap = ProjectRoadmap(
      track: 'Legal advisory',
      goal: 'g',
      milestones: [
        Milestone(title: 'Scope the matter', summary: 's', steps: ['Write it down']),
      ],
    );
    final history = [user('legal help'), const ChatMessage(id: 'l', role: ChatRole.lab, roadmap: roadmap)];

    final product = await run([...history, user('Suggest a matching product')]);
    expect(product.whereType<LabProductSuggested>().single.product.name, 'Leyreal.com');

    final step = await run([...history, user('Show me step 1')]);
    expect(textOf(step), contains('Scope the matter'));
    expect(textOf(step), contains('Write it down'));

    final cost = await run([...history, user('What does it cost?')]);
    expect(textOf(cost), contains(r'$20'));
  });
}
