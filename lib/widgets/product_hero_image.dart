import 'package:flutter/material.dart';

import '../models/product.dart';

/// Hero image with an additional scale animation (details page).
class ProductHeroImage extends StatelessWidget {
  final Product product;
  final Animation<double> scale;

  const ProductHeroImage({
    super.key,
    required this.product,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: product.heroTag,
      child: AnimatedBuilder(
        animation: scale,
        builder: (context, child) {
          return Transform.scale(scale: scale.value, child: child);
        },
        child: Image.network(
          product.image,
          fit: BoxFit.contain,
          width: double.infinity,
        ),
      ),
    );
  }
}
