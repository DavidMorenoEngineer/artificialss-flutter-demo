import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/layout/breakpoints.dart';
import '../../../../core/theme/ax_colors.dart';
import '../../../../core/theme/ax_theme.dart';
import '../../../lab_chat/presentation/bloc/lab_chat_bloc.dart';
import '../../../lab_chat/presentation/show_lab_chat.dart';
import '../app_destination.dart';
import '../navigation_cubit.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/compact_header.dart';
import '../widgets/top_nav.dart';

/// Responsive scaffold: bottom navigation on phones, top navigation on wide
/// windows, and the "Ask the Lab" button floating over both.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  void initState() {
    super.initState();
    // Web/demo deep link: `?ask=<message>` opens the lab chat and sends it.
    final ask = Uri.base.queryParameters['ask'];
    if (ask != null && ask.trim().isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.read<LabChatBloc>().add(LabMessageSent(ask));
        showLabChat(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<NavigationCubit>().state;
    final cubit = context.read<NavigationCubit>();
    final wide = context.isExpanded;
    final ax = context.ax;

    return Scaffold(
      appBar: wide
          ? AxTopNav(selected: selected, onSelected: cubit.select)
          : AxCompactHeader(onHome: () => cubit.select(AppDestination.home)),
      body: IndexedStack(
        index: selected.index,
        children: [
          for (final d in AppDestination.values)
            // Hidden tabs stop animating so they cost nothing off-screen.
            TickerMode(enabled: d == selected, child: d.pageBuilder()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showLabChat(context),
        backgroundColor: ax.primary,
        foregroundColor: ax.onPrimary,
        shape: const StadiumBorder(),
        icon: const Icon(Icons.auto_awesome_rounded),
        label: Text(
          'Ask the Lab',
          style: AxText.body(14, color: ax.onPrimary, weight: FontWeight.w600),
        ),
      ),
      bottomNavigationBar: wide ? null : AxBottomNav(selected: selected, onSelected: cubit.select),
    );
  }
}
