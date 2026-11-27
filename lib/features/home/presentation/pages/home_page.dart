import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/layout/breakpoints.dart';
import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_button.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/responsive_grid.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../lab_chat/presentation/show_lab_chat.dart';
import '../../../shell/presentation/app_destination.dart';
import '../../../shell/presentation/navigation_cubit.dart';
import '../../domain/entities/home_content.dart';
import '../cubit/home_cubit.dart';
import '../widgets/impact_orbit_art.dart';
import '../widgets/keyword_band.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadableView<HomeCubit, HomeContent>(
      builder: (context, content) => PageBody(
        children: [
          _Hero(content: content),
          const SizedBox(height: 48),
          KeywordBand(keywords: content.keywords),
          const SizedBox(height: 64),
          SectionHeader(eyebrow: 'Ethical AI Labs', title: content.labsTitle, subtitle: content.labsBody),
          const SizedBox(height: 28),
          ResponsiveGrid(
            minTileWidth: 260,
            maxColumns: 2,
            children: [for (final (i, p) in content.labs.indexed) _PillarCard(pillar: p, icon: _labIcons[i % _labIcons.length])],
          ),
          const SizedBox(height: 64),
          SectionHeader(eyebrow: 'Who We Are', title: content.whoTitle, subtitle: content.whoBody),
          const SizedBox(height: 16),
          const _Location(),
          const SizedBox(height: 28),
          ResponsiveGrid(
            minTileWidth: 240,
            maxColumns: 4,
            children: [
              for (final (i, p) in content.who.indexed)
                _PillarCard(pillar: p, icon: _whoIcons[i % _whoIcons.length], compact: true),
            ],
          ),
          const SizedBox(height: 64),
          const _ReadyToBuild(),
        ],
      ),
    );
  }

  static const _labIcons = [Icons.diversity_3_rounded, Icons.eco_outlined, Icons.visibility_outlined, Icons.menu_book_outlined];
  static const _whoIcons = [Icons.router_outlined, Icons.public_rounded, Icons.science_outlined, Icons.storefront_outlined];
}

class _Hero extends StatelessWidget {
  const _Hero({required this.content});

  final HomeContent content;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final wide = !context.isCompact && context.width >= 760;
    final headline = switch (context.windowClass) {
      WindowClass.compact => 48.0,
      WindowClass.medium => 68.0,
      WindowClass.expanded => 88.0,
    };
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: ax.primarySoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ax.primary.withValues(alpha: 0.4)),
          ),
          child: Text(content.eyebrow.toUpperCase(), style: AxText.label(color: ax.primary)),
        ),
        const SizedBox(height: 18),
        Text(content.headline, style: AxText.display(headline)),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(content.body, style: AxText.body(16, color: ax.mutedForeground)),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            AxButton(label: 'Ask the Lab', icon: Icons.auto_awesome, onPressed: () => showLabChat(context)),
            AxButton(
              label: 'See the portfolio',
              icon: Icons.arrow_forward_rounded,
              outlined: true,
              onPressed: () => context.read<NavigationCubit>().select(AppDestination.portfolio),
            ),
          ],
        ),
      ],
    );
    final art = AspectRatio(aspectRatio: wide ? 1 : 1.4, child: const ImpactOrbitArt());
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 6, child: text),
                const SizedBox(width: 32),
                Expanded(flex: 5, child: art),
              ],
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [text, const SizedBox(height: 24), art]),
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar, required this.icon, this.compact = false});

  final HomePillar pillar;
  final IconData icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      padding: EdgeInsets.all(compact ? 20 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: ax.primarySoft, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: ax.primary, size: 22),
          ),
          const SizedBox(height: 14),
          Text(pillar.title, style: AxText.display(compact ? 18 : 22)),
          const SizedBox(height: 8),
          Text(pillar.body, style: AxText.body(compact ? 13 : 14, color: ax.mutedForeground)),
        ],
      ),
    );
  }
}

class _Location extends StatelessWidget {
  const _Location();

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.place_outlined, size: 18, color: ax.accent),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            'Turrialba, Costa Rica',
            style: AxText.body(14, color: ax.foreground, weight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _ReadyToBuild extends StatelessWidget {
  const _ReadyToBuild();

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ready to Build?', style: AxText.display(28)),
                const SizedBox(height: 6),
                Text(
                  'Explore our full development capabilities, transparent engagement models, or get in touch to start your project.',
                  style: AxText.body(14, color: ax.mutedForeground),
                ),
              ],
            ),
          ),
          AxButton(
            label: 'Request a proposal',
            icon: Icons.arrow_forward_rounded,
            onPressed: () => context.read<NavigationCubit>().select(AppDestination.contact),
          ),
        ],
      ),
    );
  }
}
