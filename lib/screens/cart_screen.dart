import 'package:flutter/material.dart';
import '../providers/cart.dart';

class CartScreen extends StatelessWidget {
  final Cart cart;

  const CartScreen({
    super.key,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cart,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('My Cart'),
          ),
          body: cart.items.isEmpty
              ? const Center(
                  child: Text('Your cart is empty'),
                )
              : ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final product = cart.items[index];

                    return ListTile(
                      leading: Image.asset(
                        product.image,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(product.name),
                      subtitle: Text(
                        '${product.price.toStringAsFixed(2)} TL',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          cart.removeProduct(product);
                        },
                      ),
                    );
                  },
                ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total: ${cart.totalPrice.toStringAsFixed(2)} TL',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
    );
  }
}