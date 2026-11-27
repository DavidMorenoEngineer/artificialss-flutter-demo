import '../../../portfolio/domain/entities/product.dart';
import 'project_roadmap.dart';

/// One increment of the lab assistant's streamed reply.
sealed class LabEvent {
  const LabEvent();
}

final class LabToken extends LabEvent {
  const LabToken(this.text);
  final String text;
}

final class LabRoadmapReady extends LabEvent {
  const LabRoadmapReady(this.roadmap);
  final ProjectRoadmap roadmap;
}

final class LabProductSuggested extends LabEvent {
  const LabProductSuggested(this.product);
  final Product product;
}

final class LabQuickReplies extends LabEvent {
  const LabQuickReplies(this.replies);
  final List<String> replies;
}
