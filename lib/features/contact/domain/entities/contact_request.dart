import 'package:equatable/equatable.dart';

enum ContactField { company, website, name, email, project, description, services, budget }

/// The site's "Request a Proposal" form, sections A–E.
class ContactRequest extends Equatable {
  const ContactRequest({
    this.company = '',
    this.website = '',
    this.name = '',
    this.email = '',
    this.project = '',
    this.description = '',
    this.services = const {},
    this.budget,
  });

  static const serviceOptions = [
    'MVP Development & Prototyping',
    'App Migration & Modernization',
    'Maintenance & Hosting',
    'Prototype → Production',
  ];

  static const budgetOptions = [r'Under $5k', r'$5k – $15k', r'$15k – $50k', r'$50k+', 'Not sure yet'];

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');
  static final _site = RegExp(r'^(https?://)?([a-z0-9-]+\.)+[a-z]{2,}(/.*)?$', caseSensitive: false);

  final String company;
  final String website;
  final String name;
  final String email;
  final String project;
  final String description;
  final Set<String> services;
  final String? budget;

  /// Business rules for a submittable request — empty when valid.
  Map<ContactField, String> validate() => {
    if (name.trim().isEmpty) ContactField.name: 'Tell us who to reply to.',
    if (email.trim().isEmpty)
      ContactField.email: 'An email is required.'
    else if (!_email.hasMatch(email.trim()))
      ContactField.email: 'That email does not look right.',
    if (website.trim().isNotEmpty && !_site.hasMatch(website.trim())) ContactField.website: 'Use a domain like example.com.',
    if (description.trim().length < 20) ContactField.description: 'A sentence or two (20+ characters) helps us scope it.',
    if (services.isEmpty) ContactField.services: 'Pick at least one service.',
  };

  ContactRequest copyWith({
    String? company,
    String? website,
    String? name,
    String? email,
    String? project,
    String? description,
    Set<String>? services,
    String? budget,
  }) => ContactRequest(
    company: company ?? this.company,
    website: website ?? this.website,
    name: name ?? this.name,
    email: email ?? this.email,
    project: project ?? this.project,
    description: description ?? this.description,
    services: services ?? this.services,
    budget: budget ?? this.budget,
  );

  @override
  List<Object?> get props => [company, website, name, email, project, description, services, budget];
}
