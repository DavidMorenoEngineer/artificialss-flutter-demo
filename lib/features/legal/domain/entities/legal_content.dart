import 'package:equatable/equatable.dart';

class LegalPillar extends Equatable {
  const LegalPillar({required this.title, required this.body});

  final String title;
  final String body;

  @override
  List<Object?> get props => [title, body];
}

/// A bookable legal call (or the free written request).
class CallPlan extends Equatable {
  const CallPlan({required this.name, required this.price, required this.per, required this.body, this.popular = false});

  final String name;
  final String price;
  final String per;
  final String body;
  final bool popular;

  @override
  List<Object?> get props => [name, price, per, body, popular];
}

/// A "How We Can Help" practice area and its services.
class PracticeArea extends Equatable {
  const PracticeArea({required this.title, required this.services});

  final String title;
  final List<String> services;

  @override
  List<Object?> get props => [title, services];
}

/// One of the six Costa Rica residency categories.
class ResidencyPathway extends Equatable {
  const ResidencyPathway({required this.name, required this.category, required this.summary, this.processing});

  final String name;
  final String category;
  final String summary;
  final String? processing;

  @override
  List<Object?> get props => [name, category, summary, processing];
}

class LegalContent extends Equatable {
  const LegalContent({
    required this.title,
    required this.intro,
    required this.pillars,
    required this.calls,
    required this.areas,
    required this.pathways,
    required this.generalRequirements,
  });

  final String title;
  final String intro;
  final List<LegalPillar> pillars;
  final List<CallPlan> calls;
  final List<PracticeArea> areas;
  final List<ResidencyPathway> pathways;
  final List<String> generalRequirements;

  @override
  List<Object?> get props => [title, intro, pillars, calls, areas, pathways, generalRequirements];
}
