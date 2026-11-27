import 'package:flutter/material.dart';

import '../layout/breakpoints.dart';
import '../theme/ax_colors.dart';
import '../theme/ax_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.eyebrow, required this.title, this.subtitle, this.center = false});

  final String eyebrow;
  final String title;
  final String? subtitle;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final size = switch (context.windowClass) {
      WindowClass.compact => 34.0,
      WindowClass.medium => 42.0,
      WindowClass.expanded => 52.0,
    };
    final align = center ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = center ? TextAlign.center : TextAlign.start;
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: AxText.label(color: context.ax.primary),
          textAlign: textAlign,
        ),
        const SizedBox(height: 14),
        Text(title, style: AxText.display(size), textAlign: textAlign),
        if (subtitle != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              subtitle!,
              style: AxText.body(15, color: context.ax.mutedForeground),
              textAlign: textAlign,
            ),
          ),
        ],
      ],
    );
  }
}
