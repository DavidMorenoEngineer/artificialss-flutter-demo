import 'package:flutter/material.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../domain/entities/product.dart';
import 'status_badge.dart';

/// A product's initials on a tile tinted by its status colour.
class ProductMonogram extends StatelessWidget {
  const ProductMonogram({super.key, required this.product, this.size = 48});

  final Product product;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = StatusBadge.colorOf(product.status, context.ax);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.28), color.withValues(alpha: 0.08)],
        ),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(product.initials, style: AxText.display(size * 0.38, color: color)),
    );
  }
}
