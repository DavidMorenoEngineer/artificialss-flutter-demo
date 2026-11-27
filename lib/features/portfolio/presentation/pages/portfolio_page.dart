import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/responsive_grid.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/tag_chip.dart';
import '../../domain/entities/product.dart';
import '../cubit/portfolio_cubit.dart';
import '../cubit/portfolio_filter_cubit.dart';
import '../widgets/product_monogram.dart';
import '../widgets/status_badge.dart';
import 'product_detail_page.dart';

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageBody(
      children: [
        const SectionHeader(
          eyebrow: 'Portfolio',
          title: 'The applications we build, and the reasons we build them.',
          subtitle:
              'Each one targets a real problem we have encountered up close — costly exam preparation for students, opaque ecological data, '
              'financial tracking hidden behind paywalls.',
        ),
        const SizedBox(height: 28),
        const ResponsiveGrid(
          minTileWidth: 260,
          maxColumns: 3,
          children: [
            _Principle(
              icon: Icons.volunteer_activism_outlined,
              title: 'Started from a real need',
              body: 'Each application begins with a problem we observed in our communities, ecosystems, or daily work.',
            ),
            _Principle(
              icon: Icons.lock_open_rounded,
              title: 'Open and accessible by default',
              body: 'Free for end users wherever possible. Where there is a price, it covers infrastructure, never a paywall on information.',
            ),
            _Principle(
              icon: Icons.verified_outlined,
              title: 'Edge AI and verifiable data',
              body: 'Frontier AI paired with on-site hardware and cryptographic verification.',
            ),
          ],
        ),
        const SizedBox(height: 36),
        LoadableView<PortfolioCubit, List<Product>>(
          builder: (context, products) {
            final statuses = [
              for (final s in ProductStatus.values)
                if (products.any((p) => p.status == s)) s,
            ];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StatusChips(statuses: statuses),
                const SizedBox(height: 20),
                BlocBuilder<PortfolioFilterCubit, PortfolioFilterState>(
                  builder: (context, f) {
                    final shown = [
                      for (final p in products)
                        if (f.status == null || p.status == f.status) p,
                    ];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SHOWING ${shown.length} OF ${products.length} PRODUCTS',
                          style: AxText.label(size: 10.5, color: context.ax.mutedForeground),
                        ),
                        const SizedBox(height: 14),
                        ResponsiveGrid(
                          minTileWidth: 300,
                          maxColumns: 3,
                          children: [for (final p in shown) ProductCard(product: p)],
                        ),
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Principle extends StatelessWidget {
  const _Principle({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: ax.primary, size: 22),
          const SizedBox(height: 10),
          Text(title, style: AxText.display(17)),
          const SizedBox(height: 6),
          Text(body, style: AxText.body(13, color: ax.mutedForeground)),
        ],
      ),
    );
  }
}

class _StatusChips extends StatelessWidget {
  const _StatusChips({required this.statuses});

  final List<ProductStatus> statuses;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final selected = context.select((PortfolioFilterCubit c) => c.state.status);
    Widget chip(String label, ProductStatus? value) {
      final on = value == selected;
      return ChoiceChip(
        label: Text(label, style: AxText.body(12.5, color: on ? ax.onPrimary : ax.foreground)),
        selected: on,
        showCheckmark: false,
        selectedColor: ax.primary,
        backgroundColor: ax.card,
        side: BorderSide(color: on ? ax.primary : ax.border),
        shape: const StadiumBorder(),
        onSelected: (_) => context.read<PortfolioFilterCubit>().select(value),
      );
    }

    return Wrap(spacing: 8, runSpacing: 8, children: [chip('All', null), for (final s in statuses) chip(s.label, s)]);
  }
}

/// Portfolio card: monogram, status, summary and tags; opens the detail view.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    const maxTags = 4;
    return AxCard(
      padding: const EdgeInsets.all(20),
      onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ProductDetailPage(product: product))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductMonogram(product: product),
              const Spacer(),
              StatusBadge(status: product.status),
            ],
          ),
          const SizedBox(height: 16),
          Text(product.category.toUpperCase(), style: AxText.label(size: 10, color: ax.primary)),
          const SizedBox(height: 6),
          Text(product.name, style: AxText.display(24)),
          const SizedBox(height: 8),
          Text(
            product.summary,
            style: AxText.body(13.5, color: ax.mutedForeground),
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final t in product.tags.take(maxTags)) TagChip(t),
              if (product.tags.length > maxTags) TagChip('+${product.tags.length - maxTags}'),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'View details →',
            style: AxText.body(13, color: ax.primary, weight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
