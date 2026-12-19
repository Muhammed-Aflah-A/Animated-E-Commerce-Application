import 'package:animated_e_commerce_application/data/products_data.dart';
import 'package:animated_e_commerce_application/widgets/animated_product_item.dart';
import 'package:animated_e_commerce_application/widgets/cart_badge.dart';
import 'package:animated_e_commerce_application/widgets/product_card.dart';
import 'package:flutter/material.dart';

import 'product_details_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  int _cartCount = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
  }

  void _addToCart() {
    setState(() => _cartCount++);
  }

  void _openDetails(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsPage(
          product: products[index],
          onAddToCart: _addToCart,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shopping Store',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [CartBadge(count: _cartCount)],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.70,
        ),
        itemBuilder: (context, index) {
          return AnimatedProductItem(
            parent: _controller,
            index: index,
            child: ProductCard(
              product: products[index],
              onTap: () => _openDetails(index),
            ),
          );
        },
      ),
    );
  }
}
