import 'package:equatable/equatable.dart';

/// Release stage shown as a badge on each portfolio card.
enum ProductStatus {
  live('Live'),
  liveBeta('Live Beta'),
  openBeta('Open Beta'),
  alpha('Alpha'),
  comingSoon('Coming Soon'),
  available('Available');

  const ProductStatus(this.label);

  final String label;
}

/// One product (or productised service) from the laboratory's portfolio.
class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.headline,
    required this.summary,
    required this.status,
    required this.tags,
    required this.highlights,
    this.url,
  });

  final String id;
  final String name;

  /// Product line, e.g. "Education", "Legal Tech", "Conservation".
  final String category;

  /// The section headline from the portfolio page.
  final String headline;

  /// The card copy from the home page.
  final String summary;
  final ProductStatus status;
  final List<String> tags;
  final List<String> highlights;
  final String? url;

  String get initials =>
      name.replaceAll(RegExp(r'[^A-Za-z ]'), ' ').trim().split(RegExp(r'\s+')).map((p) => p[0]).take(2).join().toUpperCase();

  @override
  List<Object?> get props => [id, name, category, headline, summary, status, tags, highlights, url];
}
