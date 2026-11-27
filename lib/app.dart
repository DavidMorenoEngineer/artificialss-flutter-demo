import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/theme/ax_theme.dart';
import 'features/academy/presentation/cubit/academy_cubit.dart';
import 'features/academy/presentation/cubit/course_filter_cubit.dart';
import 'features/contact/presentation/cubit/contact_form_cubit.dart';
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/lab_chat/presentation/bloc/lab_chat_bloc.dart';
import 'features/legal/presentation/cubit/legal_cubit.dart';
import 'features/legal/presentation/cubit/residency_cubit.dart';
import 'features/portfolio/presentation/cubit/portfolio_cubit.dart';
import 'features/portfolio/presentation/cubit/portfolio_filter_cubit.dart';
import 'features/shell/presentation/navigation_cubit.dart';
import 'features/shell/presentation/pages/app_shell.dart';
import 'features/shell/presentation/theme_mode_cubit.dart';
import 'features/software/presentation/cubit/engagement_cubit.dart';
import 'features/software/presentation/cubit/software_cubit.dart';

class ArtificialssDemoApp extends StatelessWidget {
  const ArtificialssDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final query = Uri.base.queryParameters;
    // Providers sit above MaterialApp so pushed routes (the full-screen lab
    // chat, product details) can reach them.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<NavigationCubit>()..selectByName(query['tab'])),
        BlocProvider(create: (_) => getIt<ThemeModeCubit>()..selectByName(query['theme'])),
        BlocProvider(create: (_) => getIt<HomeCubit>()..load()),
        BlocProvider(create: (_) => getIt<PortfolioCubit>()..load()),
        BlocProvider(create: (_) => getIt<PortfolioFilterCubit>()),
        BlocProvider(create: (_) => getIt<SoftwareCubit>()..load()),
        BlocProvider(create: (_) => getIt<EngagementCubit>()),
        BlocProvider(create: (_) => getIt<LegalCubit>()..load()),
        BlocProvider(create: (_) => getIt<ResidencyCubit>()),
        BlocProvider(create: (_) => getIt<AcademyCubit>()..load()),
        BlocProvider(create: (_) => getIt<CourseFilterCubit>()),
        BlocProvider(create: (_) => getIt<ContactFormCubit>()),
        BlocProvider.value(value: getIt<LabChatBloc>()),
      ],
      child: BlocBuilder<ThemeModeCubit, ThemeMode>(
        builder: (context, mode) => MaterialApp(
          title: 'Artificialss — Flutter demo',
          debugShowCheckedModeBanner: false,
          theme: AxTheme.light,
          darkTheme: AxTheme.dark,
          themeMode: mode,
          home: const AppShell(),
        ),
      ),
    );
  }
}
