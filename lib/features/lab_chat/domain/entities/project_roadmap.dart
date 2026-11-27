import 'package:equatable/equatable.dart';

class Milestone extends Equatable {
  const Milestone({required this.title, required this.summary, required this.steps});

  final String title;
  final String summary;
  final List<String> steps;

  @override
  List<Object?> get props => [title, summary, steps];
}

/// The personalised plan the lab assistant draws from the conversation.
class ProjectRoadmap extends Equatable {
  const ProjectRoadmap({required this.track, required this.goal, required this.milestones});

  /// What kind of engagement this is, e.g. "Software build".
  final String track;
  final String goal;
  final List<Milestone> milestones;

  int get stepCount => milestones.fold(0, (sum, m) => sum + m.steps.length);

  @override
  List<Object?> get props => [track, goal, milestones];
}
