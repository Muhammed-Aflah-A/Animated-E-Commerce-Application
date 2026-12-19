import 'package:flutter/material.dart';

/// Wraps a grid item with a staggered fade + slide-up animation.
class AnimatedProductItem extends StatelessWidget {
  final Animation<double> parent;
  final int index;
  final Widget child;

  const AnimatedProductItem({
    super.key,
    required this.parent,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final start = (index * 0.15).clamp(0.0, 1.0);
    final end = (start + 0.5).clamp(0.0, 1.0);

    final animation = CurvedAnimation(
      parent: parent,
      curve: Interval(start, end, curve: Curves.easeOut),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
