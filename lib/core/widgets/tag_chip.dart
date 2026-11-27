import 'package:flutter/material.dart';

import '../theme/ax_colors.dart';
import '../theme/ax_theme.dart';

/// Small rounded tag, like the technology tags under each card on the site.
class TagChip extends StatelessWidget {
  const TagChip(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: ax.muted.withValues(alpha: ax.isDark ? 0.6 : 0.8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: AxText.body(11, color: ax.foreground.withValues(alpha: 0.85), weight: FontWeight.w500),
      ),
    );
  }
}
