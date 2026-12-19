import 'package:flutter/material.dart';
import 'pages/product_list_page.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animated Shopping App',
      theme: AppTheme.light,
      home: ProductListPage(),
    );
  }
}
