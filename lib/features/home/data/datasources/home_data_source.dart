import 'package:injectable/injectable.dart';

import '../../domain/entities/home_content.dart';

/// Static, deterministic content — no backend, matching the other showcase repos.
abstract interface class HomeDataSource {
  Future<HomeContent> fetch();
}

@LazySingleton(as: HomeDataSource)
class HomeMockDataSource implements HomeDataSource {
  const HomeMockDataSource();

  @override
  Future<HomeContent> fetch() async => const HomeContent(
    eyebrow: 'Software & AI Ethical Labs',
    headline: 'Artificialss',
    body:
        'Artificialss is an applied AI research and product laboratory. Every initiative we ship is evaluated against three criteria: '
        'technical merit, measurable social benefit, and a transparent ecological footprint.',
    keywords: [
      'Ethical AI',
      'Social Impact',
      'Edge AI',
      'Post-Quantum',
      'Open Curriculum',
      'Agentic Coding',
      'Legal Tech',
      'Conservation',
      'Data Engineering',
      'Turrialba',
    ],
    labsTitle: 'Applied AI for measurable social and ecological impact.',
    labsBody:
        "We deploy frontier agentic AI in production every day. We also recognize the technology's capacity for harm — so we treat AI "
        'as a system with consequences, and we publish the constraints we hold ourselves to.',
    labs: [
      HomePillar(
        title: 'Social Impact First',
        body:
            'Our entire product portfolio is built with environmental responsibility and social impact in mind — every release is designed '
            'to help the people, communities, and ecosystems it serves.',
      ),
      HomePillar(
        title: 'Ecological Footprint',
        body:
            'Model selection, caching, and infrastructure decisions are made with energy cost as a first-class input. We prefer Costa Rican '
            'hydro-grid hosting and report compute consumption transparently.',
      ),
      HomePillar(
        title: 'Transparent Agents',
        body:
            'In every public-facing agent — legal review, ecological audit, education — we publish the actions taken, the model used, and '
            'the human review applied. No opaque automation reaches end users.',
      ),
      HomePillar(
        title: 'Open AI Curriculum',
        body:
            'Our Academy publishes a complete ethical-AI education path — from introductory workshops to advanced programs on edge AI and '
            'agentic systems — kept free or open-source for educators, students, and community projects.',
      ),
    ],
    whoTitle: 'We build for the people and places frontier technology usually skips.',
    whoBody:
        'Artificialss is an ethical AI lab created to put edge AI, secure hardware, and accessible education into the hands of regions and '
        'communities this kind of infrastructure rarely reaches. Headquartered in Turrialba: we start with the people and small businesses '
        'around us, and our work extends across all of Costa Rica.',
    who: [
      HomePillar(
        title: 'Edge Tech for Under-Served Regions',
        body: 'We deploy frontier AI, post-quantum security, and field-grade hardware in zones that rarely see this kind of infrastructure.',
      ),
      HomePillar(
        title: 'Information Access as a Right',
        body: 'Open knowledge, open AI tooling, and translated learning materials — removing the language, geography, and cost barriers.',
      ),
      HomePillar(
        title: 'Ethical Labs Built for People',
        body: 'Every product and curriculum is designed first for the people who use it — students, educators, conservationists, small operators.',
      ),
      HomePillar(
        title: 'Local Businesses, National Reach',
        body: 'We help local businesses adopt AI, modernize their software, and navigate legal and compliance work — across Costa Rica.',
      ),
    ],
  );
}
