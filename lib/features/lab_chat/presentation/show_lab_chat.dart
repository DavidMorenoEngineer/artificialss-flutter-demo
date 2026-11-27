import 'package:flutter/material.dart';

import '../../../core/layout/breakpoints.dart';
import '../../../core/theme/ax_colors.dart';
import 'widgets/lab_chat_panel.dart';

/// Opens "Ask the Lab". Phones get a full-screen page; wide screens get a
/// floating panel anchored bottom-right. The chat bloc is provided above
/// `MaterialApp`, so history survives closing.
Future<void> showLabChat(BuildContext context) {
  if (!context.isExpanded) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (context) => LabChatPanel(onClose: () => Navigator.of(context).pop()),
      ),
    );
  }
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close Ask the Lab',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 220),
    transitionBuilder: (context, animation, _, child) => FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, 0.04), end: Offset.zero).animate(animation),
        child: child,
      ),
    ),
    pageBuilder: (context, _, _) {
      final height = MediaQuery.sizeOf(context).height;
      return Align(
        alignment: Alignment.bottomRight,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Container(
              width: 440,
              height: (height - 48).clamp(360.0, 720.0),
              decoration: BoxDecoration(
                border: Border.all(color: context.ax.primary.withValues(alpha: 0.5)),
                borderRadius: BorderRadius.circular(18),
              ),
              child: LabChatPanel(onClose: () => Navigator.of(context).pop()),
            ),
          ),
        ),
      );
    },
  );
}
