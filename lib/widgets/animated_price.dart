import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Price text that fades in using the given animation.
class AnimatedPrice extends StatelessWidget {
  final String price;
  final Animation<double> opacity;

  const AnimatedPrice({super.key, required this.price, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: opacity,
      builder: (context, child) {
        return Opacity(opacity: opacity.value, child: child);
      },
      child: Text(price, style: AppTheme.detailsPrice),
    );
  }
}
