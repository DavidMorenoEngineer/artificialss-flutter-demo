import 'package:flutter/material.dart';

import '../theme/ax_colors.dart';
import '../theme/ax_theme.dart';

/// A checked bullet line, as in the site's feature lists.
class CheckLine extends StatelessWidget {
  const CheckLine(this.text, {super.key, this.size = 14, this.color});

  final String text;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.check_circle_rounded, size: size + 3, color: color ?? ax.primary),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AxText.body(size))),
        ],
      ),
    );
  }
}
