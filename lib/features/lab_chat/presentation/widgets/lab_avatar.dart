import 'package:flutter/material.dart';

import '../../../../core/widgets/ax_logo.dart';

/// The assistant's avatar is the lab's own roundel.
class LabAvatar extends StatelessWidget {
  const LabAvatar({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) => AxLogo(size: size);
}
