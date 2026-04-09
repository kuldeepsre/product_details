import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/ProductProvider.dart';
import '../provider/cart_provider.dart';
import '../variant_resolver.dart';
import 'cart_page.dart';
class ProductDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Detail"),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, _) {
              return IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartPage()),
                  );
                },
                icon: Stack(
                  children: [
                    Icon(Icons.shopping_cart),

                    if (cart.totalItems > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: CircleAvatar(
                          radius: 8,
                          backgroundColor: Colors.red,
                          child: Text(
                            cart.totalItems.toString(),
                            style: TextStyle(fontSize: 10, color: Colors.white),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),

        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (_, provider, __) {
          final product = provider.product;
          final variant = provider.selectedVariant;

          if (product == null || variant == null) {
            return Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                    height: 120,

                    child: Image.network("${variant.image}")),
                Text("₹${variant.price}"),
                Text(variant.isInStock ? "In Stock" : "Out of Stock"),
            
                // Colors
                Wrap(
                  children: product.colors.map((color) {
                    final isSelected = color == provider.selectedColor;
                    final isAvailable = VariantResolver.availableColors(
                      product.variants,
                      provider.selectedSize!,
                    ).contains(color);
            
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ChoiceChip(
                        label: Text(color),
                        selected: isSelected,
                        onSelected: isAvailable
                            ? (_) => provider.selectColor(color)
                            : null,
                      ),
                    );
                  }).toList(),
                ),
            
                // Sizes
                Wrap(
                  children: product.sizes.map((size) {
                    final isSelected = size == provider.selectedSize;
                    final isAvailable = VariantResolver.availableSizes(
                      product.variants,
                      provider.selectedColor!,
                    ).contains(size);
            
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        onSelected: isAvailable
                            ? (_) => provider.selectSize(size)
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),

      bottomNavigationBar: Consumer2<ProductProvider, CartProvider>(
        builder: (_, productProvider, cartProvider, __) {
          final variant = productProvider.selectedVariant;

          if (variant == null) return SizedBox();

          return Container(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹${variant.price}"),
                ElevatedButton(
                  onPressed: variant.isInStock
                      ? () {
                    cartProvider.addToCart(variant);
                   /* ScaffoldMessenger.of(_).showSnackBar(
                      SnackBar(content: Text("Added to cart")),
                    );*/
                  }
                      : null,
                  child: Text(
                    variant.isInStock ? "Add to Cart" : "Out of Stock",
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}