import 'package:flutter/material.dart';

import '../theme/ax_colors.dart';
import '../theme/ax_theme.dart';

/// The site's `Button`: a fully rounded pill — solid primary by default, or a
/// bordered `outline` variant.
class AxButton extends StatelessWidget {
  const AxButton({super.key, required this.label, required this.onPressed, this.icon, this.outlined = false});

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final fg = outlined ? ax.foreground : ax.onPrimary;
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AxText.body(14, color: fg, weight: FontWeight.w600),
          ),
        ),
        if (icon != null) ...[const SizedBox(width: 8), Icon(icon, size: 18, color: fg)],
      ],
    );
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(999));
    const padding = EdgeInsets.symmetric(horizontal: 22, vertical: 14);
    return outlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              shape: shape,
              padding: padding,
              foregroundColor: ax.foreground,
              side: BorderSide(color: ax.border),
            ),
            child: child,
          )
        : FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: ax.primary,
              foregroundColor: ax.onPrimary,
              disabledBackgroundColor: ax.muted,
              shape: shape,
              padding: padding,
            ),
            child: child,
          );
  }
}
