import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Light / dark switch — the site's "Toggle theme" button. Dark is the
/// site's default.
@injectable
class ThemeModeCubit extends Cubit<ThemeMode> {
  ThemeModeCubit() : super(ThemeMode.dark);

  void toggle() => emit(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  /// Deep link for web/demos: `?theme=light`.
  void selectByName(String? name) {
    if (name == 'light') emit(ThemeMode.light);
    if (name == 'dark') emit(ThemeMode.dark);
  }
}
