import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../bloc/lab_chat_bloc.dart';
import 'lab_avatar.dart';
import 'message_bubble.dart';

/// The chat itself — hosted full-screen on phones and in a floating panel on
/// wide screens (see `showLabChat`).
class LabChatPanel extends StatefulWidget {
  const LabChatPanel({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  State<LabChatPanel> createState() => _LabChatPanelState();
}

class _LabChatPanelState extends State<LabChatPanel> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send(String text) {
    if (text.trim().isEmpty) return;
    context.read<LabChatBloc>().add(LabMessageSent(text));
    _controller.clear();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Material(
      color: ax.background,
      child: Column(
        children: [
          _Header(onClose: widget.onClose),
          Divider(height: 1, color: ax.border),
          Expanded(
            child: BlocConsumer<LabChatBloc, LabChatState>(
              listenWhen: (a, b) => a.messages.length != b.messages.length || a.messages.last != b.messages.last,
              listener: (_, _) => _scrollToEnd(),
              builder: (context, state) {
                final last = state.messages.last;
                return ListView(
                  controller: _scroll,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  children: [
                    for (final m in state.messages) MessageBubble(key: ValueKey(m.id), message: m),
                    if (!state.replying && last.quickReplies.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(left: 38, top: 6),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final r in last.quickReplies)
                              ActionChip(
                                label: Text(
                                  r,
                                  style: AxText.body(12.5, color: ax.primary, weight: FontWeight.w500),
                                ),
                                backgroundColor: ax.card,
                                side: BorderSide(color: ax.primary.withValues(alpha: 0.6)),
                                shape: const StadiumBorder(),
                                onPressed: () => _send(r),
                              ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          _Composer(controller: _controller, onSend: _send),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
        child: Row(
          children: [
            const LabAvatar(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ask the Lab', style: AxText.display(21)),
                  Text('SOFTWARE & AI ETHICAL LABS · OFFLINE DEMO', style: AxText.label(size: 9, color: ax.mutedForeground)),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Start over',
              onPressed: () => context.read<LabChatBloc>().add(const LabChatReset()),
              icon: Icon(Icons.restart_alt_rounded, color: ax.mutedForeground),
            ),
            IconButton(
              tooltip: 'Close',
              onPressed: onClose,
              icon: Icon(Icons.close_rounded, color: ax.mutedForeground),
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({required this.controller, required this.onSend});

  final TextEditingController controller;
  final ValueChanged<String> onSend;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final replying = context.select((LabChatBloc b) => b.state.replying);
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 12, 12),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: ax.border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: !replying,
                textInputAction: TextInputAction.send,
                onSubmitted: onSend,
                style: AxText.body(14),
                cursorColor: ax.primary,
                decoration: InputDecoration(
                  hintText: replying ? 'The lab is typing…' : 'Tell the lab about your project…',
                  hintStyle: AxText.body(14, color: ax.mutedForeground),
                  filled: true,
                  fillColor: ax.card,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(99),
                    borderSide: BorderSide(color: ax.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(99),
                    borderSide: BorderSide(color: ax.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(99),
                    borderSide: BorderSide(color: ax.primary),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton.filled(
              tooltip: 'Send',
              onPressed: replying ? null : () => onSend(controller.text),
              style: IconButton.styleFrom(backgroundColor: ax.primary, foregroundColor: ax.onPrimary),
              icon: const Icon(Icons.arrow_upward_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
