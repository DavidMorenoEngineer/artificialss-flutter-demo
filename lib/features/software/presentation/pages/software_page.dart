import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_button.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/check_line.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/responsive_grid.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/tag_chip.dart';
import '../../../shell/presentation/app_destination.dart';
import '../../../shell/presentation/navigation_cubit.dart';
import '../../domain/entities/software_content.dart';
import '../cubit/engagement_cubit.dart';
import '../cubit/software_cubit.dart';

class SoftwarePage extends StatelessWidget {
  const SoftwarePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadableView<SoftwareCubit, SoftwareContent>(
      builder: (context, content) => PageBody(
        children: [
          const SectionHeader(
            eyebrow: 'Software Solutions',
            title: 'Build Smarter, Ship Faster',
            subtitle: 'Software engineering powered by AI — so you focus on the vision, we handle the code.',
          ),
          const SizedBox(height: 32),
          ResponsiveGrid(
            minTileWidth: 300,
            maxColumns: 2,
            children: [for (final s in content.solutions) _SolutionCard(solution: s)],
          ),
          const SizedBox(height: 64),
          const SectionHeader(
            eyebrow: 'Agentic AI Quick Sessions',
            title: 'Idea to deployed product, in one session.',
            subtitle:
                'Every session is confidential and NDA-protected. You receive a full session summary plus your deliverable — source code, '
                'design files, or product spec — within 24 hours.',
          ),
          const SizedBox(height: 28),
          ResponsiveGrid(
            minTileWidth: 280,
            maxColumns: 3,
            children: [for (final s in content.sessions) _SessionCard(session: s)],
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final f in content.sessionFormats) TagChip(f)]),
          const SizedBox(height: 64),
          const SectionHeader(
            eyebrow: 'Engagement Models',
            title: 'Transparent pricing, zero overhead.',
            subtitle: 'Senior talent at a fraction of the cost.',
          ),
          const SizedBox(height: 24),
          _EngagementSection(models: content.engagements),
          const SizedBox(height: 40),
          AxCard(
            highlight: true,
            padding: const EdgeInsets.all(24),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 16,
              spacing: 24,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Text(
                    "This website was built entirely with the same AI-driven workflow we offer our clients. It's not a demo — it's proof "
                    'that the process works.',
                    style: AxText.body(14, color: context.ax.mutedForeground),
                  ),
                ),
                AxButton(
                  label: 'Start Your Project',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () => context.read<NavigationCubit>().select(AppDestination.contact),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SolutionCard extends StatelessWidget {
  const _SolutionCard({required this.solution});

  final SoftwareSolution solution;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('POWERED BY AI', style: AxText.label(size: 10, color: ax.accent)),
          const SizedBox(height: 10),
          Text(solution.title, style: AxText.display(22)),
          const SizedBox(height: 6),
          Text(
            solution.subtitle,
            style: AxText.body(13.5, color: ax.primary, weight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          Text(solution.body, style: AxText.body(13.5, color: ax.mutedForeground)),
          const SizedBox(height: 14),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final t in solution.tags) TagChip(t)]),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.session});

  final QuickSession session;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(session.kind.toUpperCase(), style: AxText.label(size: 10, color: ax.plum)),
          const SizedBox(height: 8),
          Text(session.title, style: AxText.display(20)),
          const SizedBox(height: 12),
          for (final p in session.points) CheckLine(p, size: 13),
        ],
      ),
    );
  }
}

class _EngagementSection extends StatelessWidget {
  const _EngagementSection({required this.models});

  final List<EngagementModel> models;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final region = context.select((EngagementCubit c) => c.state.region);
    final model = models.firstWhere((m) => m.region == region, orElse: () => models.first);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<EngagementRegion>(
          segments: [
            for (final r in EngagementRegion.values)
              ButtonSegment(
                value: r,
                label: Text(r.label, style: AxText.body(13, weight: FontWeight.w600)),
              ),
          ],
          selected: {region},
          showSelectedIcon: false,
          onSelectionChanged: (s) => context.read<EngagementCubit>().select(s.single),
          style: SegmentedButton.styleFrom(
            selectedBackgroundColor: ax.primary,
            selectedForegroundColor: ax.onPrimary,
            foregroundColor: ax.foreground,
            side: BorderSide(color: ax.border),
          ),
        ),
        const SizedBox(height: 18),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: AxCard(
            key: ValueKey(model.region),
            highlight: true,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: ax.accent.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999)),
                  child: Text(model.badge.toUpperCase(), style: AxText.label(size: 9.5, color: ax.accent)),
                ),
                const SizedBox(height: 12),
                Text(model.title, style: AxText.display(26)),
                const SizedBox(height: 8),
                Text(model.body, style: AxText.body(14, color: ax.mutedForeground)),
                const SizedBox(height: 16),
                for (final p in model.points) CheckLine(p),
                const SizedBox(height: 8),
                Text(model.footnote, style: AxText.body(12, color: ax.mutedForeground)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
