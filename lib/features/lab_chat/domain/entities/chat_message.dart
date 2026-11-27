import 'package:equatable/equatable.dart';

import '../../../portfolio/domain/entities/product.dart';
import 'project_roadmap.dart';

enum ChatRole { user, lab }

class ChatMessage extends Equatable {
  const ChatMessage({
    required this.id,
    required this.role,
    this.text = '',
    this.roadmap,
    this.product,
    this.quickReplies = const [],
    this.streaming = false,
  });

  final String id;
  final ChatRole role;
  final String text;
  final ProjectRoadmap? roadmap;
  final Product? product;
  final List<String> quickReplies;
  final bool streaming;

  ChatMessage copyWith({String? text, ProjectRoadmap? roadmap, Product? product, List<String>? quickReplies, bool? streaming}) =>
      ChatMessage(
        id: id,
        role: role,
        text: text ?? this.text,
        roadmap: roadmap ?? this.roadmap,
        product: product ?? this.product,
        quickReplies: quickReplies ?? this.quickReplies,
        streaming: streaming ?? this.streaming,
      );

  @override
  List<Object?> get props => [id, role, text, roadmap, product, quickReplies, streaming];
}
