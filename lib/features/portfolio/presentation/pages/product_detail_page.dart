import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/services/url_launcher_service.dart';
import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_button.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/check_line.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/tag_chip.dart';
import '../../../lab_chat/presentation/show_lab_chat.dart';
import '../../domain/entities/product.dart';
import '../widgets/product_monogram.dart';
import '../widgets/status_badge.dart';

/// Full product view: the portfolio section headline, highlights, the whole
/// stack, and a link out to the live product.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  Future<void> _open(BuildContext context, String url) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await getIt<UrlLauncherService>().open(url);
    result.match((_) => messenger.showSnackBar(SnackBar(content: Text('Could not open $url'))), (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final url = product.url;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ax.background,
        surfaceTintColor: Colors.transparent,
        foregroundColor: ax.foreground,
        title: Text(product.name, style: AxText.display(20)),
      ),
      body: PageBody(
        bottomInset: 48,
        children: [
          Row(
            children: [
              ProductMonogram(product: product, size: 64),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.category.toUpperCase(), style: AxText.label(color: ax.primary)),
                    const SizedBox(height: 8),
                    StatusBadge(status: product.status),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(product.headline, style: AxText.display(30)),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(product.summary, style: AxText.body(15, color: ax.mutedForeground)),
          ),
          const SizedBox(height: 28),
          AxCard(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('HIGHLIGHTS', style: AxText.label(color: ax.primary)),
                const SizedBox(height: 12),
                for (final h in product.highlights) CheckLine(h),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('STACK & TAGS', style: AxText.label(color: ax.mutedForeground)),
          const SizedBox(height: 10),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final t in product.tags) TagChip(t)]),
          const SizedBox(height: 32),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              if (url != null)
                AxButton(
                  label: 'Open ${Uri.parse(url).host}',
                  icon: Icons.open_in_new_rounded,
                  onPressed: () => _open(context, url),
                ),
              AxButton(
                label: 'Ask the Lab about it',
                icon: Icons.auto_awesome_rounded,
                outlined: true,
                onPressed: () => showLabChat(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
