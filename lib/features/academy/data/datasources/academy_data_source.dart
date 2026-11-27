import 'package:injectable/injectable.dart';

import '../../domain/entities/academy_content.dart';

/// Static, deterministic content — no backend, matching the other showcase repos.
abstract interface class AcademyDataSource {
  Future<AcademyContent> fetch();
}

@LazySingleton(as: AcademyDataSource)
class AcademyMockDataSource implements AcademyDataSource {
  const AcademyMockDataSource();

  static const _edu = 'Educators & Students';
  static const _pro = 'Professional & Technical';

  @override
  Future<AcademyContent> fetch() async => const AcademyContent(
    tracks: [
      TrainingTrack(
        level: 'Beginner',
        title: 'AI for Educators and Students',
        format: '2-hour workshop',
        audience: 'Teachers, students, university faculty',
        body:
            'An honest, practical starting point: how to use AI as a study and teaching tool without losing critical thinking or academic '
            'integrity.',
        topics: ['Effective prompting', 'Academic integrity', 'Classroom policy', 'Inclusive language'],
      ),
      TrainingTrack(
        level: 'Intermediate',
        title: 'Context Engineering',
        format: '2-hour workshop',
        audience: 'Developers, team leads, power users',
        body:
            'The technical foundations every team needs before adopting agentic AI: system prompts, MCP servers, skills, subagents, and '
            'designing context for reliability rather than trial-and-error.',
        topics: ['System prompts', 'MCP servers', 'Skills system', 'Subagent design'],
      ),
      TrainingTrack(
        level: 'Advanced',
        title: 'Agentic Coding & Workflow Design',
        format: '4-week intensive · 8 sessions · ~16 hours',
        audience: 'Engineering teams and senior developers',
        body:
            'Our flagship intensive: design, build, and deploy a production-grade agentic workflow end-to-end, with real enterprise case '
            'studies in every session.',
        topics: ['Multi-agent orchestration', 'MCP integrations', 'Observability', 'Production deployment'],
      ),
    ],
    courses: [
      Course(title: 'AI for Educators', level: 'Beginner', duration: '2 hours', format: 'Workshop', track: _edu),
      Course(title: 'AI for Students', level: 'Beginner', duration: '2 hours', format: 'Workshop', track: _edu),
      Course(title: 'AI in Education', level: 'Intermediate', duration: '2 hours', format: 'Workshop', track: _edu),
      Course(
        title: 'Inclusive Language — Academic & Formal',
        level: 'All Levels',
        duration: '2 hours',
        format: 'Workshop',
        track: _edu,
      ),
      Course(title: 'Context Engineering', level: 'Intermediate', duration: '2 hours', format: 'Workshop', track: _pro),
      Course(title: 'Agentic Coding', level: 'Intermediate–Advanced', duration: '2 hours', format: 'Workshop', track: _pro),
      Course(title: 'Agentic Workflow Design', level: 'Advanced', duration: '4 weeks', format: 'Intensive Program', track: _pro),
    ],
    tools: [
      'Claude Code',
      'Cursor',
      'Antigravity',
      'Google AI Studio',
      'Figma AI',
      'Supabase MCP',
      'Vercel',
      'Playwright',
      'MCP',
    ],
  );
}
