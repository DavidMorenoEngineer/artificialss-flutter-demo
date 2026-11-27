import 'package:injectable/injectable.dart';

import '../../domain/entities/software_content.dart';

/// Static, deterministic content — no backend, matching the other showcase repos.
abstract interface class SoftwareDataSource {
  Future<SoftwareContent> fetch();
}

@LazySingleton(as: SoftwareDataSource)
class SoftwareMockDataSource implements SoftwareDataSource {
  const SoftwareMockDataSource();

  @override
  Future<SoftwareContent> fetch() async => const SoftwareContent(
    solutions: [
      SoftwareSolution(
        title: 'AI-Powered Product Design & Prototyping',
        subtitle: 'Design, prototyping, and creation of systems, apps, and products with applied AI.',
        body:
            'Architecture, tech stack and AI adoption strategy locked in before a single screen is built — then straight into a working '
            'prototype on whichever platform fits, validated with real users in weeks, not months.',
        tags: ['Design', 'Prototyping', 'MVP'],
      ),
      SoftwareSolution(
        title: 'AI-Driven Application Modernization',
        subtitle: 'Modernization and migration of systems, apps, and products with applied AI.',
        body:
            'Native, cross-platform or backend: consolidate fragmented codebases, move monoliths to serverless or Rust services, close '
            'legacy security gaps — in phases, with rollback safety and zero downtime.',
        tags: ['Modernization', 'Migration', 'Legacy Systems'],
      ),
      SoftwareSolution(
        title: 'Data Engineering & Migration with AI',
        subtitle: 'Creation and migration of data with applied AI.',
        body:
            'Automated Python and AI pipelines that source, structure, clean, migrate and continuously audit data — pipelines, databases '
            'and APIs handed off as yours to keep.',
        tags: ['Data Engineering', 'Migration', 'APIs'],
      ),
      SoftwareSolution(
        title: 'Agentic AI Quick Sessions & AI Development',
        subtitle: 'Rapid-start sessions for people who want to build a project or product.',
        body: 'AI-accelerated development as Agentic Coding, Agentic UI Design, or Agentic Product Design.',
        tags: ['Agentic Coding', 'Agentic UI', 'Agentic Product'],
      ),
    ],
    sessions: [
      QuickSession(
        kind: 'Code',
        title: 'Agentic Coding',
        points: [
          'Web (Next.js/TypeScript), Android, iOS & Kotlin Multiplatform in one session',
          'Firebase (Firestore, FCM, Auth) or Supabase (Postgres, pgvector, Edge Functions)',
        ],
      ),
      QuickSession(
        kind: 'Design',
        title: 'Agentic UI Design',
        points: [
          'Figma AI (Figma Make): prototypes & design systems inside your Figma workspace',
          'Stitch: prompt or image reference → high-fidelity UI design + frontend code',
        ],
      ),
      QuickSession(
        kind: 'Strategy',
        title: 'Agentic Product Design',
        points: [
          'Firebase vs. Supabase: real-time + mobile push vs. Postgres + pgvector + Claude MCP',
          'Google AI Studio vs. Vertex AI: fast Gemini prototyping vs. production-grade inference',
        ],
      ),
    ],
    sessionFormats: [
      'Private — 1:1 Sprint, idea to deployed product in 4 hours',
      'Group — up to 8 participants, ideal for team sprints',
    ],
    engagements: [
      EngagementModel(
        region: EngagementRegion.unitedStates,
        badge: 'Priority',
        title: 'United States Outsourcing',
        body:
            'Hire our group of experts and AI agents under a straightforward 1099 contractor agreement. The team is led by a U.S. citizen, '
            'ensuring no W-8BEN forms, no payroll withholding friction, and zero agency markup.',
        points: [
          '35–50% savings vs. California & Delaware senior engineer salaries',
          'Direct 1099 contractor relationship — clean tax documentation',
          'U.S.-led operations eliminate international compliance overhead',
          'Senior-level output powered by agentic AI workflows',
        ],
        footnote: 'U.S. clients receive a 1099-NEC at year-end. No W-2 obligations, no benefits overhead.',
      ),
      EngagementModel(
        region: EngagementRegion.costaRica,
        badge: 'Flat Rate',
        title: 'Costa Rica — SMBs & Government',
        body:
            'We support national business growth with a predictable flat-rate model. Full-stack project development with no surprise '
            'invoices — capped monthly cost so you can plan ahead. Also available for public sector projects through SICOP.',
        points: [
          'Flat monthly rate — predictable, no hidden fees',
          'Full-stack development: web, mobile, AI integration',
          'Same senior team and AI-driven workflow',
          'Registered SICOP vendor for public procurement',
          'Compliant with Hacienda contracting standards',
        ],
        footnote: 'Final rates are tailored per project scope and engagement length.',
      ),
    ],
  );
}
