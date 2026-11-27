import 'package:flutter/material.dart';

import '../theme/ax_colors.dart';

/// The site's card: a `bg-card` surface, a 1 px `border` and `rounded-lg`
/// corners — primary-coloured border when highlighted.
class AxCard extends StatelessWidget {
  const AxCard({super.key, required this.child, this.padding = const EdgeInsets.all(20), this.highlight = false, this.onTap});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Material(
      color: ax.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: highlight ? ax.primary : ax.border, width: highlight ? 1.5 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
