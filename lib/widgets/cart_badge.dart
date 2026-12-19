import 'package:flutter/material.dart';

class CartBadge extends StatelessWidget {
  final int count;

  const CartBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: Badge(
        label: Text('$count'),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
