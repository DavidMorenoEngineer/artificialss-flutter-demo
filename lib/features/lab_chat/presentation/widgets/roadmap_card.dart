import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../domain/entities/project_roadmap.dart';
import '../bloc/lab_chat_bloc.dart';

/// The project roadmap the lab assistant "draws" inside the conversation:
/// milestones open into tickable steps, and progress is tracked in the bloc.
class RoadmapCard extends StatelessWidget {
  const RoadmapCard({super.key, required this.messageId, required this.roadmap});

  final String messageId;
  final ProjectRoadmap roadmap;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final done = context.select((LabChatBloc b) => b.state.doneSteps);
    final doneCount = done.where((id) => id.startsWith('$messageId:')).length;
    final progress = roadmap.stepCount == 0 ? 0.0 : doneCount / roadmap.stepCount;
    // Material (not a coloured DecoratedBox) so the ExpansionTiles' ink shows.
    return Material(
      color: ax.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: ax.primary.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.route_rounded, color: ax.primary, size: 18),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'YOUR PROJECT ROADMAP',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AxText.label(size: 10.5, color: ax.primary),
                  ),
                ),
                const Spacer(),
                Text('$doneCount / ${roadmap.stepCount}', style: AxText.label(size: 10.5, color: ax.mutedForeground)),
              ],
            ),
            const SizedBox(height: 8),
            Text(roadmap.track.toUpperCase(), style: AxText.label(size: 9.5, color: ax.accent)),
            const SizedBox(height: 4),
            Text(roadmap.goal, style: AxText.display(19)),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: progress),
                duration: const Duration(milliseconds: 350),
                builder: (_, value, _) =>
                    LinearProgressIndicator(value: value, minHeight: 5, backgroundColor: ax.muted, color: ax.primary),
              ),
            ),
            const SizedBox(height: 6),
            for (var m = 0; m < roadmap.milestones.length; m++)
              _MilestoneTile(messageId: messageId, index: m, milestone: roadmap.milestones[m], initiallyOpen: m == 0),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.visibility_outlined, size: 13, color: ax.mutedForeground),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Drafted by an offline, deterministic engine — no model call, nothing sent.',
                    style: AxText.body(10.5, color: ax.mutedForeground),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MilestoneTile extends StatelessWidget {
  const _MilestoneTile({required this.messageId, required this.index, required this.milestone, required this.initiallyOpen});

  final String messageId;
  final int index;
  final Milestone milestone;
  final bool initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final done = context.select((LabChatBloc b) => b.state.doneSteps);
    final finished = [for (var s = 0; s < milestone.steps.length; s++) done.contains(LabChatBloc.stepId(messageId, index, s))]
        .where((d) => d)
        .length;
    final complete = finished == milestone.steps.length;
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: initiallyOpen,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: 6),
        iconColor: ax.primary,
        collapsedIconColor: ax.mutedForeground,
        leading: CircleAvatar(
          radius: 13,
          backgroundColor: complete ? ax.primary : ax.muted,
          child: complete
              ? Icon(Icons.check_rounded, size: 16, color: ax.onPrimary)
              : Text('${index + 1}', style: AxText.label(size: 11, color: ax.foreground)),
        ),
        title: Text(milestone.title, style: AxText.body(14, weight: FontWeight.w600)),
        subtitle: Text(milestone.summary, style: AxText.body(12, color: ax.mutedForeground)),
        children: [
          for (var s = 0; s < milestone.steps.length; s++)
            _StepRow(
              stepId: LabChatBloc.stepId(messageId, index, s),
              text: milestone.steps[s],
              done: done.contains(LabChatBloc.stepId(messageId, index, s)),
            ),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.stepId, required this.text, required this.done});

  final String stepId;
  final String text;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => context.read<LabChatBloc>().add(LabStepToggled(stepId)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? ax.primary : Colors.transparent,
                border: Border.all(color: done ? ax.primary : ax.mutedForeground, width: 1.5),
              ),
              child: done ? Icon(Icons.check_rounded, size: 14, color: ax.onPrimary) : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: AxText.body(
                  13,
                  color: done ? ax.mutedForeground : ax.foreground,
                ).copyWith(decoration: done ? TextDecoration.lineThrough : null),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
