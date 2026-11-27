import '../../../portfolio/data/datasources/portfolio_catalog.dart';
import '../../../portfolio/domain/entities/product.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/lab_event.dart';
import '../../domain/entities/project_roadmap.dart';

/// How fast the lab assistant "types". Tests use [LabTiming.instant].
class LabTiming {
  const LabTiming({this.thinking = const Duration(milliseconds: 700), this.perWord = const Duration(milliseconds: 28)});

  static const instant = LabTiming(thinking: Duration.zero, perWord: Duration.zero);

  final Duration thinking;
  final Duration perWord;
}

/// What the visitor needs from the lab — the one thing it asks about.
enum LabNeed {
  software('Software build'),
  legal('Legal advisory'),
  linguistic('Linguistic audit'),
  training('AI training'),
  data('Data engineering');

  const LabNeed(this.label);

  final String label;
}

/// A deterministic, offline stand-in for the lab's assistant model.
///
/// It reproduces the intended behaviour — *listen first*, ask one clarifying
/// question (what kind of help), then draw a personalised project roadmap and
/// point to a matching product — without any API key or network call. The
/// [LabDataSource] seam is where a real LLM client would plug in.
class LabEngine {
  const LabEngine({this.timing = const LabTiming()});

  final LabTiming timing;

  static const clarifyingReplies = ['A software build', 'Legal advisory', 'Linguistic audit', 'AI training', 'Data engineering'];
  static const roadmapReplies = ['Show me step 1', 'Suggest a matching product', 'What does it cost?'];

  Stream<LabEvent> reply(List<ChatMessage> history) async* {
    final userTurns = history.where((m) => m.role == ChatRole.user).toList();
    final lower = userTurns.last.text.toLowerCase();
    final roadmap = history.where((m) => m.roadmap != null).map((m) => m.roadmap!).lastOrNull;

    await Future<void>.delayed(timing.thinking);

    if (roadmap != null) {
      yield* _followUp(lower, roadmap, userTurns.map((m) => m.text).join(' ').toLowerCase());
      return;
    }

    final all = userTurns.map((m) => m.text).join(' ').toLowerCase();
    final need = needOf(all);

    if (need == null && userTurns.length == 1) {
      yield* _say(
        "Thanks — that's a good place to start. Before I sketch anything: which kind of help fits best — "
        'a software build, legal or linguistic work, AI training, or data engineering?',
      );
      yield const LabQuickReplies(clarifyingReplies);
      return;
    }

    final n = need ?? LabNeed.software;
    final variant = _variantOf(n, all);
    yield* _say("${_acknowledge(n, variant)} Here's the roadmap I'd draw — four milestones, small steps you can tick off.");
    yield LabRoadmapReady(_buildRoadmap(n, variant, userTurns.first.text));
    yield* _say(
      continued: true,
      'Tap a milestone to open its steps. Want to see the first one, or a product we built the same way?',
    );
    yield const LabQuickReplies(roadmapReplies);
  }

  /// Classifies the visitor's need; `null` when it is not clear yet.
  static LabNeed? needOf(String t) {
    if (RegExp(r'linguist|inclusive|style (guide|manual)|standards|\bapa\b|\biso\b|brand voice|translat|copywrit').hasMatch(t)) {
      return LabNeed.linguistic;
    }
    if (RegExp(
      r'legal|\blaw|lawyer|attorney|contract|residen|visa|immigra|expat|real estate|relocat|incorporat|pensionado|nomad|moving to costa rica|move to costa rica',
    ).hasMatch(t)) {
      return LabNeed.legal;
    }
    if (RegExp(r'train|teach|course|workshop|learn|academy|educat|student|upskill|classroom').hasMatch(t)) {
      return LabNeed.training;
    }
    if (RegExp(r'\bdata\b|dataset|pipeline|\betl\b|crawl|scrap|database|no api').hasMatch(t)) return LabNeed.data;
    if (RegExp(
      r'\bapps?\b|software|\bmvp\b|prototype|website|web ?app|saas|startup|moderni|legacy|mobile|\bios\b|android|backend|kotlin|flutter',
    ).hasMatch(t)) {
      return LabNeed.software;
    }
    return null;
  }

  /// Second axis of personalisation, per need.
  bool _variantOf(LabNeed n, String t) => switch (n) {
    LabNeed.software => RegExp(r'moderni|migrat|legacy|existing|rewrite|old (app|system)').hasMatch(t),
    LabNeed.legal => RegExp(r'residen|visa|move|moving|relocat|retire|nomad|expat|pensionado|immigra').hasMatch(t),
    LabNeed.training => RegExp(r'develop|engineer|\bcod|agentic|\bdev').hasMatch(t),
    LabNeed.linguistic || LabNeed.data => false,
  };

  String _acknowledge(LabNeed n, bool v) => switch (n) {
    LabNeed.software when v => 'Modernizing a live system is about safety first — phases you can roll back.',
    LabNeed.software => 'New products go best when the big decisions are made before the first screen.',
    LabNeed.legal when v => 'Residency is a paperwork marathon, so we split it into short laps.',
    LabNeed.legal => "Legal questions get cheaper the earlier they're asked.",
    LabNeed.linguistic => 'Standards work is mostly consistency — a manual first, then the documents.',
    LabNeed.training when v => 'Agentic engineering is a skill you build in layers: context, then code, then workflows.',
    LabNeed.training => 'The best AI training starts with your real lessons, not a vendor deck.',
    LabNeed.data => 'Good data work starts with knowing every source — even the ones with no API.',
  };

  static Product suggestionFor(LabNeed n, bool variant) => PortfolioCatalog.byId(switch (n) {
    LabNeed.software => variant ? 'cryptoally' : 'papasar',
    LabNeed.legal => 'leyreal',
    LabNeed.linguistic => 'linguistic-audit',
    LabNeed.training => variant ? 'leyreal-api' : 'lettras',
    LabNeed.data => 'data-engineering',
  });

  Stream<LabEvent> _followUp(String lower, ProjectRoadmap roadmap, String all) async* {
    final need = LabNeed.values.firstWhere((n) => n.label == roadmap.track, orElse: () => LabNeed.software);
    final variant = _variantOf(need, all);
    if (RegExp(r'product|suggest|match|example|portfolio|built').hasMatch(lower)) {
      final product = suggestionFor(need, variant);
      yield* _say(
        "Here's one from our own portfolio that went through the same steps — open the Portfolio tab for the full story:",
      );
      yield LabProductSuggested(product);
      yield const LabQuickReplies(['Show me step 1', 'What does it cost?', 'How do I contact you?']);
    } else if (RegExp(r'step 1|first step|start|begin|next').hasMatch(lower)) {
      final first = roadmap.milestones.first;
      yield* _say(
        'Your first milestone is "${first.title}". Step one: ${first.steps.first}. '
        "Keep it small and concrete — it's the step that makes the rest real.",
      );
      yield const LabQuickReplies(['Suggest a matching product', 'What does it cost?']);
    } else if (RegExp(r'cost|price|pay|rate|budget|how much|fee').hasMatch(lower)) {
      yield* _say(_cost(need));
      yield const LabQuickReplies(['Show me step 1', 'How do I contact you?']);
    } else if (RegExp(r'contact|human|proposal|talk to|email|reach').hasMatch(lower)) {
      yield* _say(
        'Open the Contact tab and send a proposal request — or write to info@artificialss.ai. '
        'Every request gets a written reply from the team, not a bot.',
      );
      yield const LabQuickReplies(['Show me step 1', 'Suggest a matching product']);
    } else if (RegExp(r'thank|great|awesome|love|perfect').hasMatch(lower)) {
      yield* _say(
        'Glad it helps. You have a ${roadmap.stepCount}-step roadmap — technology that reaches the people it should serve starts small.',
      );
      yield const LabQuickReplies(['Show me step 1']);
    } else {
      yield* _say(
        "Understood. Let's keep it simple: pick the next unchecked step on your roadmap and do just that. "
        'If it feels too big, tell me and I will break it down further.',
      );
      yield const LabQuickReplies(['Show me step 1', 'Suggest a matching product']);
    }
  }

  String _cost(LabNeed n) => switch (n) {
    LabNeed.software || LabNeed.data =>
      'Two engagement models. U.S. clients hire the team under a 1099 contractor agreement — 35–50% savings vs. California & '
          'Delaware senior engineer salaries. Costa Rican SMBs and public bodies get a flat monthly rate (we are a registered SICOP '
          'vendor). Final rates are tailored per scope — see Software Solutions.',
    LabNeed.legal =>
      r'A 30-minute Quick Consultation is $20 and a Full Advisory Hour is $40, both with a licensed Costa Rican lawyer, in English or '
          r'Spanish. A written Legal Info Request is free. For residency, the government fee is $50 plus about $128–133 for the DIMEX card.',
    LabNeed.linguistic =>
      'Linguistic Audit workflows are quoted per organisation and document volume. Send a sample through the Contact tab and we will '
          'scope it — bilingual delivery included.',
    LabNeed.training =>
      'Workshops run 2 hours; the Agentic Workflow Design intensive is 4 weeks — 8 sessions, about 16 hours. Groups of 10 or more '
          'get a discount and priority scheduling. See the Academy tab.',
  };

  /// Streams [text] word by word. [continued] adds the space that separates
  /// it from text already streamed in the same message.
  Stream<LabEvent> _say(String text, {bool continued = false}) async* {
    final words = text.split(' ');
    for (var i = 0; i < words.length; i++) {
      if (timing.perWord > Duration.zero) await Future<void>.delayed(timing.perWord);
      yield LabToken(i == 0 && !continued ? words[i] : ' ${words[i]}');
    }
  }

  ProjectRoadmap _buildRoadmap(LabNeed n, bool v, String idea) {
    const handOff = Milestone(
      title: 'Hand-off',
      summary: 'Yours to keep and run.',
      steps: [
        'Document the architecture and the stack decision',
        'Transfer repos, infrastructure and credentials',
        'Plan maintenance — in-house or with us',
      ],
    );
    final milestones = switch (n) {
      LabNeed.software when v => const [
        Milestone(
          title: 'Audit',
          summary: 'Know exactly what you are moving.',
          steps: [
            'Inventory codebases, dependencies and data stores',
            'Flag security gaps: unpatched dependencies, outdated auth, unencrypted data',
            'Decide: stay fully native or unify into Kotlin Multiplatform',
          ],
        ),
        Milestone(
          title: 'Plan the phases',
          summary: 'Every phase reversible.',
          steps: [
            'Split the migration into small phases',
            'Define rollback criteria for each phase',
            'Start with the module that hurts the most',
          ],
        ),
        Milestone(
          title: 'Migrate',
          summary: 'Zero downtime, QA before production.',
          steps: [
            'Migrate phase one behind a feature flag',
            'Run QA validation before it reaches production',
            'Wire AI capabilities in as you go',
          ],
        ),
        handOff,
      ],
      LabNeed.software => const [
        Milestone(
          title: 'Discovery',
          summary: 'Lock the big decisions before the first screen.',
          steps: [
            'Write the problem and the first user in one paragraph',
            'Pick the platform: web, native iOS/Android or Compose Multiplatform',
            'Agree on an architecture and an AI adoption strategy',
          ],
        ),
        Milestone(
          title: 'Prototype',
          summary: 'A clickable version in front of real users.',
          steps: [
            'Turn decisions into layouts with Figma AI or Stitch',
            'Build the thinnest working slice with Claude Code',
            'Test it with five real users',
          ],
        ),
        Milestone(
          title: 'MVP',
          summary: 'The smallest version worth paying for.',
          steps: [
            'Wire the backend on Supabase or Firebase',
            'Set up CI/CD from day one',
            'Release to a first cohort and track one metric',
          ],
        ),
        handOff,
      ],
      LabNeed.legal when v => const [
        Milestone(
          title: 'Pick your pathway',
          summary: 'Six routes — choose the one you can prove.',
          steps: [
            'Compare Pensionado, Rentista, Investor, Digital Nomad, Family Tie and Worker',
            'Check which income or investment you can certify',
            r'Book a 30-minute call with a licensed attorney ($20)',
          ],
        ),
        Milestone(
          title: 'Gather documents',
          summary: 'Apostilled and translated.',
          steps: [
            'Passport (apostilled) and registration form',
            'Criminal background check — valid 6 months, apostilled and translated',
            'Medical certificate and consular registration',
          ],
        ),
        Milestone(
          title: 'File with the DGME',
          summary: 'Through the Trámite Ya platform.',
          steps: [
            r'Pay the $50 application fee at BCR',
            'Take fingerprints at the Ministry of Public Security',
            'Submit the complete file',
          ],
        ),
        Milestone(
          title: 'After approval',
          summary: 'Stay renewable.',
          steps: ['Enroll in the CCSS within 22 business days', 'Collect your DIMEX card', 'Diary the renewal date'],
        ),
      ],
      LabNeed.legal => const [
        Milestone(
          title: 'Scope the matter',
          summary: 'One clear question.',
          steps: [
            'Write the question down in two or three sentences',
            'Scan any contract with Leyreal.com to flag risky clauses',
            r'Book a 30-minute call ($20) or send a free info request',
          ],
        ),
        Milestone(
          title: 'Meet your attorney',
          summary: 'A licensed Costa Rican lawyer for your case.',
          steps: [
            'Get matched with the right licensed attorney',
            'Share documents ahead of the call',
            'Agree on scope and fees in writing',
          ],
        ),
        Milestone(
          title: 'Execute',
          summary: 'The paperwork, done right.',
          steps: [
            'Incorporation (SA / SRL), permits or contracts as needed',
            'Title and lien searches for any property involved',
            'Review labor and CCSS obligations',
          ],
        ),
        Milestone(
          title: 'Stay compliant',
          summary: 'No surprises next year.',
          steps: [
            'Calendar the annual compliance filings',
            'Keep the signed contract set in one place',
            'Re-check with Leyreal.com when the law changes',
          ],
        ),
      ],
      LabNeed.linguistic => const [
        Milestone(
          title: 'Diagnose',
          summary: 'Know the gap between today and the standard.',
          steps: [
            'Collect a sample of documents, contracts and product copy',
            'Pick the target standard: APA, ISO, brand voice or inclusive language',
            'Choose the languages — English, Spanish or both',
          ],
        ),
        Milestone(
          title: 'Write the manual',
          summary: 'Calibrated to your industry and audience.',
          steps: [
            'Draft your custom institutional manual',
            'Add examples and edge cases from your own documents',
            'Produce a quick-reference card for staff',
          ],
        ),
        Milestone(
          title: 'Migrate documents',
          summary: 'AI-assisted at scale.',
          steps: [
            'Rewrite documents in bulk against the new standard',
            'Deliver a change report per file',
            'Attorney review wherever legal language is involved',
          ],
        ),
        Milestone(
          title: 'Adopt',
          summary: 'Make the standard the default.',
          steps: [
            'Roll out with the adoption guide',
            'Run an Inclusive Language workshop for the team',
            'Automate drafts with the inclusive-language MCP (in development)',
          ],
        ),
      ],
      LabNeed.training when v => const [
        Milestone(
          title: 'Foundations',
          summary: 'Context before code.',
          steps: [
            'Take Context Engineering (2-hour workshop)',
            "Write your team's first shared system prompt",
            'Connect one MCP server to your tools',
          ],
        ),
        Milestone(
          title: 'Agentic coding',
          summary: 'Ship a real feature with an agent.',
          steps: [
            'Ship a small feature end-to-end with Claude Code',
            'Design one skill and one subagent',
            'Add tests the agent must keep green',
          ],
        ),
        Milestone(
          title: 'Workflows',
          summary: 'The 4-week intensive.',
          steps: [
            'Join Agentic Workflow Design (8 sessions)',
            'Orchestrate a multi-agent workflow',
            'Add observability and security boundaries',
          ],
        ),
        Milestone(
          title: 'Production',
          summary: 'Transparent by default.',
          steps: [
            'Deploy the workflow behind human review',
            'Publish what the agent does and which model it uses',
            'Demo it at the live showcase',
          ],
        ),
      ],
      LabNeed.training => const [
        Milestone(
          title: 'Start',
          summary: 'An honest, practical first workshop.',
          steps: [
            'Book "AI for Educators" or "AI for Students" (2 hours)',
            'List the classes where AI already shows up',
            'Draft a one-page classroom AI policy',
          ],
        ),
        Milestone(
          title: 'Practise',
          summary: 'Keep critical thinking in charge.',
          steps: [
            'Practise effective prompting on a real lesson',
            'Learn to spot hallucinations and verify sources',
            'Agree on academic-integrity rules',
          ],
        ),
        Milestone(
          title: 'Apply',
          summary: 'One real lesson, start to finish.',
          steps: [
            'Use AI for one lesson plan and one rubric',
            'Print vocabulary sheets with Lettras.org',
            'Collect student feedback',
          ],
        ),
        Milestone(
          title: 'Grow',
          summary: 'From one class to the whole school.',
          steps: [
            'Add "AI in Education" (Intermediate)',
            'Take the Inclusive Language workshop',
            'Ask about group rates for 10 or more',
          ],
        ),
      ],
      LabNeed.data => const [
        Milestone(
          title: 'Map the sources',
          summary: 'Every source, even the ones with no API.',
          steps: [
            'List every source, including portals with no API',
            'Reverse-engineer the structure of undocumented systems',
            'Decide what is public and what stays private',
          ],
        ),
        Milestone(
          title: 'Build the pipeline',
          summary: 'Resumable and structured.',
          steps: [
            'Build a checkpointed, resumable crawler',
            'Clean and normalise into a schema — Postgres, MySQL, MongoDB or Firestore',
            'Expose it through a REST or GraphQL API',
          ],
        ),
        Milestone(
          title: 'Audit continuously',
          summary: 'Accurate as sources change.',
          steps: [
            'Start a rigor register for defects and drift',
            'Schedule continuous re-verification',
            'Make every record citable to its source',
          ],
        ),
        Milestone(
          title: 'Hand-off',
          summary: 'You own the data — we claim none of it.',
          steps: [
            'Deliver pipeline, database and documentation',
            'Transfer the cloud infrastructure',
            'Train your team to maintain it in-house',
          ],
        ),
      ],
    };
    return ProjectRoadmap(track: n.label, goal: idea.length > 70 ? '${idea.substring(0, 67)}…' : idea, milestones: milestones);
  }
}
