import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_button.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/section_header.dart';
import '../../domain/entities/contact_request.dart';
import '../cubit/contact_form_cubit.dart';

/// "Request a Proposal": a validated form with a mock submission — no network.
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final status = context.select((ContactFormCubit c) => c.state.status);
    return PageBody(
      children: [
        const SectionHeader(
          eyebrow: 'Software Proposal',
          title: 'Request a Proposal',
          subtitle: "Ready to turn your idea into reality? Tell us about your project and we'll get back to you with a formal proposal.",
        ),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: status == ContactStatus.success ? const _Success() : const _Form(),
          ),
        ),
        const SizedBox(height: 24),
        Text('Or write to info@artificialss.ai', style: AxText.body(13, color: context.ax.mutedForeground)),
      ],
    );
  }
}

class _Form extends StatefulWidget {
  const _Form();

  @override
  State<_Form> createState() => _FormState();
}

class _FormState extends State<_Form> {
  late final Map<ContactField, TextEditingController> _c;

  @override
  void initState() {
    super.initState();
    final r = context.read<ContactFormCubit>().state.request;
    _c = {
      ContactField.company: TextEditingController(text: r.company),
      ContactField.website: TextEditingController(text: r.website),
      ContactField.name: TextEditingController(text: r.name),
      ContactField.email: TextEditingController(text: r.email),
      ContactField.project: TextEditingController(text: r.project),
      ContactField.description: TextEditingController(text: r.description),
    };
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final cubit = context.read<ContactFormCubit>();
    final state = context.watch<ContactFormCubit>().state;
    String? err(ContactField f) => state.showErrors ? state.errors[f] : null;

    Widget field(
      ContactField f,
      String label,
      ContactRequest Function(ContactRequest, String) apply, {
      String? hint,
      int lines = 1,
      TextInputType? type,
    }) => _Field(
      key: ValueKey('contact-${f.name}'),
      controller: _c[f]!,
      label: label,
      hint: hint,
      error: err(f),
      lines: lines,
      type: type,
      onChanged: (v) => cubit.edit((r) => apply(r, v)),
    );

    final submitting = state.status == ContactStatus.submitting;
    return AxCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Step('A', 'Company Information'),
          field(ContactField.company, 'Company Name', (r, v) => r.copyWith(company: v)),
          field(
            ContactField.website,
            'Company Website',
            (r, v) => r.copyWith(website: v),
            hint: 'example.com',
            type: TextInputType.url,
          ),
          const _Step('B', 'Contact Person'),
          field(ContactField.name, 'Contact Name *', (r, v) => r.copyWith(name: v)),
          field(ContactField.email, 'Contact Email *', (r, v) => r.copyWith(email: v), type: TextInputType.emailAddress),
          const _Step('C', 'Project Details'),
          field(ContactField.project, 'Project Name', (r, v) => r.copyWith(project: v)),
          field(
            ContactField.description,
            'Project Description *',
            (r, v) => r.copyWith(description: v),
            hint: 'What are you building, and for whom?',
            lines: 4,
          ),
          const _Step('D', 'Services Requested *'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in ContactRequest.serviceOptions)
                FilterChip(
                  label: Text(
                    s,
                    style: AxText.body(12.5, color: state.request.services.contains(s) ? ax.onPrimary : ax.foreground),
                  ),
                  selected: state.request.services.contains(s),
                  showCheckmark: false,
                  selectedColor: ax.primary,
                  backgroundColor: ax.card,
                  side: BorderSide(color: state.request.services.contains(s) ? ax.primary : ax.border),
                  shape: const StadiumBorder(),
                  onSelected: (_) => cubit.toggleService(s),
                ),
            ],
          ),
          if (err(ContactField.services) case final e?) ...[
            const SizedBox(height: 6),
            Text(e, style: AxText.body(12, color: Theme.of(context).colorScheme.error)),
          ],
          const _Step('E', 'Budget & Timeline'),
          DropdownButtonFormField<String>(
            initialValue: state.request.budget,
            isExpanded: true,
            dropdownColor: ax.card,
            decoration: _decoration(context, 'Estimated Budget'),
            hint: Text('Select a budget range', style: AxText.body(14, color: ax.mutedForeground)),
            items: [
              for (final b in ContactRequest.budgetOptions)
                DropdownMenuItem(
                  value: b,
                  child: Text(b, style: AxText.body(14)),
                ),
            ],
            onChanged: (v) => cubit.edit((r) => r.copyWith(budget: v)),
          ),
          const SizedBox(height: 24),
          if (state.status == ContactStatus.failure)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                'Something went wrong — please try again.',
                style: AxText.body(13, color: Theme.of(context).colorScheme.error),
              ),
            ),
          SizedBox(
            width: double.infinity,
            child: AxButton(
              label: submitting ? 'Sending…' : 'Submit Proposal Request',
              icon: submitting ? null : Icons.send_rounded,
              onPressed: submitting ? null : cubit.submit,
            ),
          ),
          if (state.showErrors && state.errors.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              'Please fix ${state.errors.length} highlighted ${state.errors.length == 1 ? 'field' : 'fields'}.',
              style: AxText.body(12.5, color: Theme.of(context).colorScheme.error),
            ),
          ],
        ],
      ),
    );
  }
}

InputDecoration _decoration(BuildContext context, String label, {String? hint, String? error}) {
  final ax = context.ax;
  OutlineInputBorder border(Color c) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: c),
  );
  return InputDecoration(
    labelText: label,
    hintText: hint,
    errorText: error,
    labelStyle: AxText.body(14, color: ax.mutedForeground),
    hintStyle: AxText.body(14, color: ax.mutedForeground.withValues(alpha: 0.7)),
    filled: true,
    fillColor: ax.background,
    enabledBorder: border(ax.border),
    focusedBorder: border(ax.primary),
    errorBorder: border(Theme.of(context).colorScheme.error),
    focusedErrorBorder: border(Theme.of(context).colorScheme.error),
  );
}

class _Field extends StatelessWidget {
  const _Field({
    super.key,
    required this.controller,
    required this.label,
    required this.onChanged,
    this.hint,
    this.error,
    this.lines = 1,
    this.type,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? error;
  final int lines;
  final TextInputType? type;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        minLines: lines,
        maxLines: lines,
        keyboardType: type ?? (lines > 1 ? TextInputType.multiline : TextInputType.text),
        style: AxText.body(14),
        cursorColor: context.ax.primary,
        decoration: _decoration(context, label, hint: hint, error: error),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step(this.letter, this.title);

  final String letter;
  final String title;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 14),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: ax.primarySoft, shape: BoxShape.circle),
            child: Text(letter, style: AxText.label(size: 11, color: ax.primary)),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: AxText.display(17))),
        ],
      ),
    );
  }
}

class _Success extends StatelessWidget {
  const _Success();

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final state = context.watch<ContactFormCubit>().state;
    return AxCard(
      highlight: true,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle_rounded, color: ax.primary, size: 44),
          const SizedBox(height: 14),
          Text('Proposal request received', style: AxText.display(26)),
          const SizedBox(height: 8),
          Text(
            'Thank you, ${state.request.name.trim()}. We will reply to ${state.request.email.trim()} with a formal proposal. '
            'This is a demo — nothing was sent over the network.',
            style: AxText.body(14, color: ax.mutedForeground),
          ),
          const SizedBox(height: 14),
          Text('REFERENCE ${state.reference ?? ''}', style: AxText.label(color: ax.primary)),
          const SizedBox(height: 22),
          AxButton(label: 'Send another request', outlined: true, onPressed: context.read<ContactFormCubit>().reset),
        ],
      ),
    );
  }
}
