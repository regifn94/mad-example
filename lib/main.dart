import 'package:flutter/material.dart';

import 'model/product.dart';
import 'pages/detail_page.dart';
import 'pages/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final Product dummyProduct = Product(
    name: "Product",
    brand: "Brand",
    image: "https://picsum.photos/300",
    price: 10.99,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/detail': (context) {
          final product = ModalRoute.of(context)!.settings.arguments as Product;

          return DetailPage(product: product);
        },
      },
    );
  }
}
