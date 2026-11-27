import 'package:equatable/equatable.dart';

/// One of the four "Powered by AI" service lines.
class SoftwareSolution extends Equatable {
  const SoftwareSolution({required this.title, required this.subtitle, required this.body, required this.tags});

  final String title;
  final String subtitle;
  final String body;
  final List<String> tags;

  @override
  List<Object?> get props => [title, subtitle, body, tags];
}

/// An Agentic AI Quick Session (Code · Design · Strategy).
class QuickSession extends Equatable {
  const QuickSession({required this.kind, required this.title, required this.points});

  final String kind;
  final String title;
  final List<String> points;

  @override
  List<Object?> get props => [kind, title, points];
}

enum EngagementRegion {
  unitedStates('United States'),
  costaRica('Costa Rica');

  const EngagementRegion(this.label);

  final String label;
}

class EngagementModel extends Equatable {
  const EngagementModel({
    required this.region,
    required this.badge,
    required this.title,
    required this.body,
    required this.points,
    required this.footnote,
  });

  final EngagementRegion region;
  final String badge;
  final String title;
  final String body;
  final List<String> points;
  final String footnote;

  @override
  List<Object?> get props => [region, badge, title, body, points, footnote];
}

class SoftwareContent extends Equatable {
  const SoftwareContent({
    required this.solutions,
    required this.sessions,
    required this.sessionFormats,
    required this.engagements,
  });

  final List<SoftwareSolution> solutions;
  final List<QuickSession> sessions;
  final List<String> sessionFormats;
  final List<EngagementModel> engagements;

  @override
  List<Object?> get props => [solutions, sessions, sessionFormats, engagements];
}
