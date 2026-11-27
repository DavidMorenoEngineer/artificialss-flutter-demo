import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme_mode_cubit.dart';

/// Sun / moon button — the site's "Toggle theme".
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final dark = context.watch<ThemeModeCubit>().state == ThemeMode.dark;
    return IconButton(
      tooltip: 'Toggle theme',
      onPressed: context.read<ThemeModeCubit>().toggle,
      icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined, color: color, size: 20),
    );
  }
}
