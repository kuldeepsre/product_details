import 'package:flutter/material.dart';
import 'package:online_shop/provider/ProductProvider.dart';
import 'package:online_shop/provider/cart_provider.dart';
import 'package:online_shop/repo/fake_product_repository.dart';
import 'package:online_shop/screens/product_detail_page.dart';
import 'package:provider/provider.dart';



void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
          ProductProvider(FakeProductRepository())..loadProduct(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ProductDetailPage(),
      ),
    );
  }
}