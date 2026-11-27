import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../../core/widgets/ax_button.dart';
import '../../../../core/widgets/ax_card.dart';
import '../../../../core/widgets/loadable_view.dart';
import '../../../../core/widgets/page_body.dart';
import '../../../../core/widgets/responsive_grid.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/tag_chip.dart';
import '../../../shell/presentation/app_destination.dart';
import '../../../shell/presentation/navigation_cubit.dart';
import '../../domain/entities/academy_content.dart';
import '../cubit/academy_cubit.dart';
import '../cubit/course_filter_cubit.dart';

class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadableView<AcademyCubit, AcademyContent>(
      builder: (context, content) {
        final ax = context.ax;
        final tracks = [
          'All',
          ...{for (final c in content.courses) c.track},
        ];
        return PageBody(
          children: [
            const SectionHeader(
              eyebrow: 'Artificialss Academy',
              title: 'Learn AI That Actually Works',
              subtitle: 'Practical AI workshops and programs for educators, professionals, and developers. Designed for Costa Rica and Latin America.',
            ),
            const SizedBox(height: 14),
            Text(
              '✦ Courses in Spanish · In-person San José or online · EN available on request ✦',
              style: AxText.body(12.5, color: ax.accent, weight: FontWeight.w500),
            ),
            const SizedBox(height: 32),
            Text('THREE LEARNING TRACKS', style: AxText.label(color: ax.mutedForeground)),
            const SizedBox(height: 14),
            ResponsiveGrid(minTileWidth: 290, maxColumns: 3, children: [for (final t in content.tracks) _TrackCard(track: t)]),
            const SizedBox(height: 56),
            Text('COURSE CATALOG', style: AxText.label(color: ax.mutedForeground)),
            const SizedBox(height: 14),
            const _SearchField(),
            const SizedBox(height: 14),
            _TrackChips(tracks: tracks),
            const SizedBox(height: 20),
            BlocBuilder<CourseFilterCubit, CourseFilterState>(
              builder: (context, f) {
                final q = f.query.trim().toLowerCase();
                final shown = [
                  for (final c in content.courses)
                    if ((f.track == 'All' || c.track == f.track) &&
                        (q.isEmpty || c.title.toLowerCase().contains(q) || c.level.toLowerCase().contains(q)))
                      c,
                ];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SHOWING ${shown.length} OF ${content.courses.length} COURSES',
                      style: AxText.label(size: 10.5, color: ax.mutedForeground),
                    ),
                    const SizedBox(height: 14),
                    if (shown.isEmpty)
                      Text('No course matches that yet.', style: AxText.body(14, color: ax.mutedForeground))
                    else
                      ResponsiveGrid(minTileWidth: 260, maxColumns: 3, children: [for (final c in shown) _CourseCard(course: c)]),
                  ],
                );
              },
            ),
            const SizedBox(height: 14),
            Text(
              'All courses are primarily in Spanish. Groups of 10 or more receive a discount and priority scheduling.',
              style: AxText.body(12, color: ax.mutedForeground),
            ),
            const SizedBox(height: 40),
            Text('TOOLS WE TEACH', style: AxText.label(color: ax.mutedForeground)),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [for (final t in content.tools) TagChip(t)]),
            const SizedBox(height: 40),
            AxCard(
              highlight: true,
              padding: const EdgeInsets.all(24),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 16,
                spacing: 24,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Need custom training for your organization?', style: AxText.display(22)),
                        const SizedBox(height: 6),
                        Text(
                          'We design tailored programs for your industry, team size, and goals. In-person, online, or hybrid.',
                          style: AxText.body(14, color: ax.mutedForeground),
                        ),
                      ],
                    ),
                  ),
                  AxButton(
                    label: 'Request a Custom Program',
                    onPressed: () => context.read<NavigationCubit>().select(AppDestination.contact),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TrackCard extends StatelessWidget {
  const _TrackCard({required this.track});

  final TrainingTrack track;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final levelColor = switch (track.level) {
      'Beginner' => ax.primary,
      'Intermediate' => ax.plum,
      _ => ax.accent,
    };
    return AxCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(track.level.toUpperCase(), style: AxText.label(size: 10, color: levelColor)),
          const SizedBox(height: 8),
          Text(track.title, style: AxText.display(21)),
          const SizedBox(height: 6),
          Text(track.format, style: AxText.body(12.5, weight: FontWeight.w600)),
          Text(track.audience, style: AxText.body(12.5, color: ax.mutedForeground)),
          const SizedBox(height: 10),
          Text(track.body, style: AxText.body(13.5, color: ax.mutedForeground)),
          const SizedBox(height: 12),
          Wrap(spacing: 6, runSpacing: 6, children: [for (final t in track.topics) TagChip(t)]),
        ],
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return TextField(
      onChanged: context.read<CourseFilterCubit>().search,
      style: AxText.body(14),
      cursorColor: ax.primary,
      decoration: InputDecoration(
        hintText: 'Search courses and levels',
        hintStyle: AxText.body(14, color: ax.mutedForeground),
        prefixIcon: Icon(Icons.search_rounded, color: ax.mutedForeground),
        filled: true,
        fillColor: ax.card,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99),
          borderSide: BorderSide(color: ax.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(99),
          borderSide: BorderSide(color: ax.primary),
        ),
      ),
    );
  }
}

class _TrackChips extends StatelessWidget {
  const _TrackChips({required this.tracks});

  final List<String> tracks;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    final selected = context.select((CourseFilterCubit c) => c.state.track);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final t in tracks)
          ChoiceChip(
            label: Text(t, style: AxText.body(12.5, color: t == selected ? ax.onPrimary : ax.foreground)),
            selected: t == selected,
            showCheckmark: false,
            selectedColor: ax.primary,
            backgroundColor: ax.card,
            side: BorderSide(color: t == selected ? ax.primary : ax.border),
            shape: const StadiumBorder(),
            onSelected: (_) => context.read<CourseFilterCubit>().selectTrack(t),
          ),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final ax = context.ax;
    return AxCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(course.level.toUpperCase(), style: AxText.label(size: 10, color: ax.primary)),
          const SizedBox(height: 8),
          Text(course.title, style: AxText.display(19)),
          const SizedBox(height: 6),
          Text('${course.duration} · ${course.format}', style: AxText.body(12.5, color: ax.mutedForeground)),
          const SizedBox(height: 14),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Spot noted for "${course.title}" — finish the request in the Contact tab.')),
              );
              context.read<NavigationCubit>().select(AppDestination.contact);
            },
            child: Text(
              'Reserve a Spot →',
              style: AxText.body(13, color: ax.primary, weight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
