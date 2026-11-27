import 'package:flutter/material.dart';

/// The Artificialss roundel, rendered from the site's `logo.svg`.
class AxLogo extends StatelessWidget {
  const AxLogo({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/logo.png',
    width: size,
    height: size,
    filterQuality: FilterQuality.medium,
    semanticLabel: 'Artificialss logo',
  );
}
