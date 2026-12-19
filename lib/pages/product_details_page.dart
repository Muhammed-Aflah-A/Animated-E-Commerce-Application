import 'package:animated_e_commerce_application/models/product.dart';
import 'package:animated_e_commerce_application/theme/app_theme.dart';
import 'package:animated_e_commerce_application/widgets/add_to_cart_button.dart';
import 'package:animated_e_commerce_application/widgets/animated_price.dart';
import 'package:animated_e_commerce_application/widgets/product_hero_image.dart';
import 'package:flutter/material.dart';


class ProductDetailsPage extends StatefulWidget {
  final Product product;
  final VoidCallback onAddToCart;

  const ProductDetailsPage({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _imageScale;
  late final Animation<double> _priceFade;

  bool _isAdded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _imageScale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _priceFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeIn),
      ),
    );
    _controller.forward();
  }

  void _addProduct() {
    if (_isAdded) return;
    setState(() => _isAdded = true);
    widget.onAddToCart();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 5,
              child: Center(
                child: ProductHeroImage(
                  product: product,
                  scale: _imageScale,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(product.name, style: AppTheme.detailsTitle),
            const SizedBox(height: 12),
            AnimatedPrice(price: product.formattedPrice, opacity: _priceFade),
            const SizedBox(height: 15),
            const Text(
              'Premium quality product with a modern design. '
              'Enjoy the best shopping experience.',
              style: AppTheme.description,
            ),
            const Spacer(),
            Center(
              child: AddToCartButton(isAdded: _isAdded, onTap: _addProduct),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
