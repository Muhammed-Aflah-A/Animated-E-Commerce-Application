import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AddToCartButton extends StatelessWidget {
  final bool isAdded;
  final VoidCallback onTap;

  const AddToCartButton({super.key, required this.isAdded, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      width: isAdded ? 160 : 300,
      height: 55,
      decoration: BoxDecoration(
        color: isAdded ? AppTheme.success : AppTheme.primary,
        borderRadius: BorderRadius.circular(30),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Text(
            isAdded ? 'Added' : 'Add to Cart',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
