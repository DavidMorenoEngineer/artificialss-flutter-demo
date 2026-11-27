import 'package:equatable/equatable.dart';

/// One of the three learning tracks (Beginner → Advanced).
class TrainingTrack extends Equatable {
  const TrainingTrack({
    required this.level,
    required this.title,
    required this.format,
    required this.audience,
    required this.body,
    required this.topics,
  });

  final String level;
  final String title;
  final String format;
  final String audience;
  final String body;
  final List<String> topics;

  @override
  List<Object?> get props => [level, title, format, audience, body, topics];
}

/// A bookable workshop or program from the course catalog.
class Course extends Equatable {
  const Course({required this.title, required this.level, required this.duration, required this.format, required this.track});

  final String title;
  final String level;
  final String duration;
  final String format;

  /// "Educators & Students" or "Professional & Technical".
  final String track;

  @override
  List<Object?> get props => [title, level, duration, format, track];
}

class AcademyContent extends Equatable {
  const AcademyContent({required this.tracks, required this.courses, required this.tools});

  final List<TrainingTrack> tracks;
  final List<Course> courses;

  /// Tools covered in the professional track.
  final List<String> tools;

  @override
  List<Object?> get props => [tracks, courses, tools];
}
