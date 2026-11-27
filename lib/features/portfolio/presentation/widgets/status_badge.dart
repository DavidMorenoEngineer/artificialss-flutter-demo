import 'package:flutter/material.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../domain/entities/product.dart';

/// Pill badge for a product's release stage (Live Beta, Alpha, Coming Soon…).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final ProductStatus status;

  static Color colorOf(ProductStatus status, AxPalette ax) => switch (status) {
    ProductStatus.live || ProductStatus.liveBeta || ProductStatus.available => ax.primary,
    ProductStatus.openBeta => ax.plum,
    ProductStatus.alpha => ax.accent,
    ProductStatus.comingSoon => ax.mutedForeground,
  };

  @override
  Widget build(BuildContext context) {
    final color = colorOf(status, context.ax);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(status.label.toUpperCase(), style: AxText.label(size: 9.5, color: color)),
        ],
      ),
    );
  }
}
