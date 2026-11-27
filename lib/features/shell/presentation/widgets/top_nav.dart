import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/layout/breakpoints.dart';
import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_logo.dart';
import '../app_destination.dart';
import 'theme_toggle.dart';

/// Website-style header for wide windows: logo and wordmark left, the nav
/// links and theme toggle right. Always dark, like artificialss.ai's header,
/// with the primary-tinted bottom rule.
class AxTopNav extends StatelessWidget implements PreferredSizeWidget {
  const AxTopNav({super.key, required this.selected, required this.onSelected});

  final AppDestination selected;
  final ValueChanged<AppDestination> onSelected;

  static const _bar = Color(0xE00A0C0E); // rgba(10, 12, 14, 0.88)
  static const _fg = Color(0xFFF8FAFC);

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Container(
        decoration: BoxDecoration(
          color: _bar,
          border: Border(bottom: BorderSide(color: AxPalette.dark.primary.withValues(alpha: 0.5))),
        ),
        child: SafeArea(
          bottom: false,
          child: Container(
            height: preferredSize.height,
            padding: EdgeInsets.symmetric(horizontal: context.gutter),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: Breakpoints.contentMaxWidth),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => onSelected(AppDestination.home),
                      borderRadius: BorderRadius.circular(999),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const AxLogo(size: 48),
                          const SizedBox(width: 12),
                          Text('Artificialss', style: AxText.display(22, color: _fg)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    // Scales the links down instead of overflowing on ~900px windows.
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final d in AppDestination.values)
                              _Link(destination: d, selected: d == selected, onTap: () => onSelected(d)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const ThemeToggle(color: _fg),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link({required this.destination, required this.selected, required this.onTap});

  final AppDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final green = AxPalette.dark.primary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? green.withValues(alpha: 0.18) : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          destination.label,
          style: AxText.body(
            13.5,
            color: selected ? const Color(0xFF7FD3B2) : AxPalette.dark.mutedForeground,
            weight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
