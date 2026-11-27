import 'package:flutter/material.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../portfolio/domain/entities/product.dart';
import '../../../portfolio/presentation/pages/product_detail_page.dart';
import '../../../portfolio/presentation/widgets/product_monogram.dart';
import '../../../portfolio/presentation/widgets/status_badge.dart';
import '../../domain/entities/chat_message.dart';
import 'lab_avatar.dart';
import 'roadmap_card.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final isUser = message.role == ChatRole.user;
    final maxWidth = MediaQuery.sizeOf(context).width;
    final bubbleMax = (maxWidth * 0.8).clamp(0.0, 360.0);
    final hasText = message.text.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[const LabAvatar(size: 30), const SizedBox(width: 8)],
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: message.roadmap != null ? 420 : bubbleMax),
              child: Column(
                crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  if (hasText || message.streaming)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: isUser ? ax.primary : ax.card,
                        border: isUser ? null : Border.all(color: ax.border),
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(16),
                          topRight: const Radius.circular(16),
                          bottomLeft: Radius.circular(isUser ? 16 : 4),
                          bottomRight: Radius.circular(isUser ? 4 : 16),
                        ),
                      ),
                      child: hasText
                          ? Text(message.text, style: AxText.body(14, color: isUser ? ax.onPrimary : ax.foreground))
                          : const _TypingDots(),
                    ),
                  if (message.roadmap != null) ...[
                    const SizedBox(height: 8),
                    RoadmapCard(messageId: message.id, roadmap: message.roadmap!),
                  ],
                  if (message.product != null) ...[const SizedBox(height: 8), _ProductChip(product: message.product!)],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductChip extends StatelessWidget {
  const _ProductChip({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return Material(
      color: ax.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: ax.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ProductDetailPage(product: product))),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ProductMonogram(product: product, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: AxText.body(14, weight: FontWeight.w600)),
                    Text(product.category, style: AxText.body(12, color: ax.mutedForeground)),
                    const SizedBox(height: 6),
                    StatusBadge(status: product.status),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: ax.mutedForeground),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = context.ax.primary;
    return SizedBox(
      width: 36,
      height: 20,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, _) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 3; i++)
              Opacity(
                opacity: 0.35 + 0.65 * (((_c.value * 3 - i) % 3) < 1 ? 1 - ((_c.value * 3 - i) % 3) : 0),
                child: CircleAvatar(radius: 3.5, backgroundColor: dot),
              ),
          ],
        ),
      ),
    );
  }
}
