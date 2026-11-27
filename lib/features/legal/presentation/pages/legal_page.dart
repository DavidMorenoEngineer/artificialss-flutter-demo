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
import '../../../portfolio/data/datasources/portfolio_catalog.dart';
import '../../../portfolio/presentation/pages/product_detail_page.dart';
import '../../../shell/presentation/app_destination.dart';
import '../../../shell/presentation/navigation_cubit.dart';
import '../../domain/entities/legal_content.dart';
import '../cubit/legal_cubit.dart';
import '../cubit/residency_cubit.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadableView<LegalCubit, LegalContent>(
      builder: (context, content) {
        final ax = context.ax;
        void book(String what) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$what — send your details from the Contact tab and we will confirm a time.')));
          context.read<NavigationCubit>().select(AppDestination.contact);
        }

        return PageBody(
          children: [
            SectionHeader(eyebrow: 'Legal Advisory', title: content.title, subtitle: content.intro),
            const SizedBox(height: 28),
            ResponsiveGrid(
              minTileWidth: 230,
              maxColumns: 4,
              children: [
                for (final p in content.pillars)
                  AxCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.verified_user_outlined, color: ax.primary, size: 22),
                        const SizedBox(height: 10),
                        Text(p.title, style: AxText.display(17)),
                        const SizedBox(height: 6),
                        Text(p.body, style: AxText.body(13, color: ax.mutedForeground)),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 40),
            const _LeyrealPromo(),
            const SizedBox(height: 64),
            const SectionHeader(
              eyebrow: 'Talk to us',
              title: 'Need guidance? Book a legal call.',
              subtitle:
                  'Answers to any question about the Costa Rican legal system on a one-on-one call, in English or Spanish, connected with a '
                  'licensed Costa Rican lawyer.',
            ),
            const SizedBox(height: 28),
            ResponsiveGrid(
              minTileWidth: 260,
              maxColumns: 3,
              children: [for (final c in content.calls) _CallCard(plan: c, onBook: () => book(c.name))],
            ),
            const SizedBox(height: 12),
            Text(
              'Advisory service only. Artificialss does not provide binding legal representation — we connect you with independent, licensed '
              'Costa Rican attorneys suited to your case.',
              style: AxText.body(12, color: ax.mutedForeground),
            ),
            const SizedBox(height: 64),
            const SectionHeader(
              eyebrow: 'Comprehensive Legal Solutions',
              title: 'How We Can Help',
              subtitle: "Whether you're relocating, investing, or growing a business in Costa Rica.",
            ),
            const SizedBox(height: 28),
            ResponsiveGrid(
              minTileWidth: 280,
              maxColumns: 3,
              children: [
                for (final a in content.areas)
                  AxCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.title, style: AxText.display(19)),
                        const SizedBox(height: 12),
                        for (final s in a.services) CheckLine(s, size: 13),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 64),
            const SectionHeader(
              eyebrow: '2026–2027 Guide',
              title: 'Costa Rica Residency Pathways',
              subtitle: 'Six legal routes to residency — from retirees to digital nomads. We handle the full process.',
            ),
            const SizedBox(height: 24),
            _Pathways(pathways: content.pathways, general: content.generalRequirements),
            const SizedBox(height: 8),
            Text(
              'Fees set by DGME under Laws 8764, 9996 & 10008. Subject to change.',
              style: AxText.body(12, color: ax.mutedForeground),
            ),
          ],
        );
      },
    );
  }
}

class _LeyrealPromo extends StatelessWidget {
  const _LeyrealPromo();

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final leyreal = PortfolioCatalog.byId('leyreal');
    return AxCard(
      highlight: true,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('LIVE BETA · AI-POWERED', style: AxText.label(color: ax.primary)),
          const SizedBox(height: 10),
          Text('Know your legal standing — for free.', style: AxText.display(26)),
          const SizedBox(height: 8),
          Text(
            'Leyreal.com is our free, open-access app for Costa Rica. Look up legal information in plain language and scan your documents so '
            'AI can tell you whether the legal aspects check out before you sign anything.',
            style: AxText.body(14, color: ax.mutedForeground),
          ),
          const SizedBox(height: 16),
          AxButton(
            label: 'About Leyreal.com',
            icon: Icons.arrow_forward_rounded,
            outlined: true,
            onPressed: () =>
                Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ProductDetailPage(product: leyreal))),
          ),
          const SizedBox(height: 10),
          Text(
            'For guidance only — not a substitute for a licensed attorney.',
            style: AxText.body(11.5, color: ax.mutedForeground),
          ),
        ],
      ),
    );
  }
}

class _CallCard extends StatelessWidget {
  const _CallCard({required this.plan, required this.onBook});

  final CallPlan plan;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      highlight: plan.popular,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(plan.name, style: AxText.display(19))),
              if (plan.popular)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(color: ax.accent.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(999)),
                  child: Text('MOST POPULAR', style: AxText.label(size: 9, color: ax.accent)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text(plan.price, style: AxText.display(38, color: ax.primary)),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(plan.per, style: AxText.body(13, color: ax.mutedForeground)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(plan.body, style: AxText.body(13.5, color: ax.mutedForeground)),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: AxButton(
              label: plan.price == 'Free' ? 'Request Info' : 'Book ${plan.per.replaceAll('/ ', '')}',
              onPressed: onBook,
              outlined: !plan.popular,
            ),
          ),
        ],
      ),
    );
  }
}

class _Pathways extends StatelessWidget {
  const _Pathways({required this.pathways, required this.general});

  final List<ResidencyPathway> pathways;
  final List<String> general;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final selected = context.watch<ResidencyCubit>().state;
    final p = pathways.firstWhere((x) => x.name == selected, orElse: () => pathways.first);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final x in pathways)
              ChoiceChip(
                label: Text(x.name, style: AxText.body(12.5, color: x == p ? ax.onPrimary : ax.foreground)),
                selected: x == p,
                showCheckmark: false,
                selectedColor: ax.primary,
                backgroundColor: ax.card,
                side: BorderSide(color: x == p ? ax.primary : ax.border),
                shape: const StadiumBorder(),
                onSelected: (_) => context.read<ResidencyCubit>().select(x.name),
              ),
          ],
        ),
        const SizedBox(height: 18),
        AxCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(p.category.toUpperCase(), style: AxText.label(size: 10, color: ax.primary)),
              const SizedBox(height: 8),
              Text(p.name, style: AxText.display(28)),
              const SizedBox(height: 8),
              Text(p.summary, style: AxText.body(14, color: ax.mutedForeground)),
              if (p.processing != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.schedule_rounded, size: 16, color: ax.accent),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text('Estimated processing: ${p.processing}', style: AxText.body(13, weight: FontWeight.w600)),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              Text('GENERAL REQUIREMENTS', style: AxText.label(size: 10, color: ax.mutedForeground)),
              const SizedBox(height: 10),
              for (final g in general) CheckLine(g, size: 13),
            ],
          ),
        ),
      ],
    );
  }
}
