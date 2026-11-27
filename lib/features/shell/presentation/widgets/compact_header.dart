import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_logo.dart';
import 'theme_toggle.dart';

/// Phone header: logo + wordmark left, theme toggle right. Always dark, like
/// the website's header.
class AxCompactHeader extends StatelessWidget implements PreferredSizeWidget {
  const AxCompactHeader({super.key, required this.onHome});

  final VoidCallback onHome;

  static const _bar = Color(0xE00A0C0E); // rgba(10, 12, 14, 0.88) from the site header
  static const _fg = Color(0xFFF8FAFC);

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Light status-bar icons on the always-dark header.
      value: SystemUiOverlayStyle.light,
      child: Container(
        decoration: BoxDecoration(
          color: _bar,
          border: Border(bottom: BorderSide(color: AxPalette.dark.primary.withValues(alpha: 0.5))),
        ),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: preferredSize.height,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 6),
              child: Row(
                children: [
                  InkWell(
                    onTap: onHome,
                    borderRadius: BorderRadius.circular(999),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AxLogo(size: 34),
                        const SizedBox(width: 10),
                        Text('Artificialss', style: AxText.display(20, color: _fg)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const ThemeToggle(color: _fg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
