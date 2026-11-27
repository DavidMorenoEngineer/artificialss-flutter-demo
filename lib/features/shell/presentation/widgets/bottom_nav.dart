import 'package:flutter/material.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../app_destination.dart';

/// All six website nav items in one bar. Material's NavigationBar is capped
/// at five destinations, so this is a purpose-built equal-width bar.
class AxBottomNav extends StatelessWidget {
  const AxBottomNav({super.key, required this.selected, required this.onSelected});

  final AppDestination selected;
  final ValueChanged<AppDestination> onSelected;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Container(
      decoration: BoxDecoration(
        color: ax.card,
        border: Border(top: BorderSide(color: ax.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              for (final d in AppDestination.values)
                Expanded(
                  child: _Item(destination: d, selected: d == selected, onTap: () => onSelected(d)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.destination, required this.selected, required this.onTap});

  final AppDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final color = selected ? ax.primary : ax.mutedForeground;
    return Semantics(
      button: true,
      selected: selected,
      label: destination.label,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 40,
              height: 24,
              decoration: BoxDecoration(
                color: selected ? ax.primarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Icon(selected ? destination.selectedIcon : destination.icon, size: 19, color: color),
            ),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  destination.shortLabel,
                  maxLines: 1,
                  style: AxText.body(10.5, color: color, weight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
