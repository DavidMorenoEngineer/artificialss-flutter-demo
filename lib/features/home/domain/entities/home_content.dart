import 'package:equatable/equatable.dart';

/// A titled paragraph — one Ethical AI Labs commitment or Who We Are pillar.
class HomePillar extends Equatable {
  const HomePillar({required this.title, required this.body});

  final String title;
  final String body;

  @override
  List<Object?> get props => [title, body];
}

class HomeContent extends Equatable {
  const HomeContent({
    required this.eyebrow,
    required this.headline,
    required this.body,
    required this.keywords,
    required this.labsTitle,
    required this.labsBody,
    required this.labs,
    required this.whoTitle,
    required this.whoBody,
    required this.who,
  });

  final String eyebrow;
  final String headline;
  final String body;
  final List<String> keywords;
  final String labsTitle;
  final String labsBody;
  final List<HomePillar> labs;
  final String whoTitle;
  final String whoBody;
  final List<HomePillar> who;

  @override
  List<Object?> get props => [eyebrow, headline, body, keywords, labsTitle, labsBody, labs, whoTitle, whoBody, who];
}
