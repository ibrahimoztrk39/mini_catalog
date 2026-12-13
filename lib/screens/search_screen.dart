
import 'package:flutter/material.dart';
import '../data/product_service.dart';
import '../models/product.dart';
import '../providers/cart.dart';

class SearchScreen extends StatefulWidget {
  final Cart cart;

  const SearchScreen({
    super.key,
    required this.cart,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ProductService productService = ProductService();

  late Future<List<Product>> productsFuture;

  String searchQuery = '';
  bool sortByPrice = false;

  @override
  void initState() {
    super.initState();
    productsFuture = productService.loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Products'),
      ),
      body: FutureBuilder<List<Product>>(
        future: productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Error loading products'),
            );
          }

          final filteredProducts = snapshot.data!.where((product) {
            return product.name
                .toLowerCase()
                .contains(searchQuery.toLowerCase());
          }).toList();

          if (sortByPrice) {
            filteredProducts.sort(
              (a, b) => a.price.compareTo(b.price),
            );
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  keyboardType: TextInputType.text,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                  cursorColor: Colors.blue,
                  decoration: const InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                ),
              ),
              SwitchListTile(
                title: const Text('Sort by price'),
                value: sortByPrice,
                onChanged: (value) {
                  setState(() {
                    sortByPrice = value;
                  });
                },
              ),
              Expanded(
                child: filteredProducts.isEmpty
                    ? const Center(
                        child: Text('No products found'),
                      )
                    : ListView.builder(
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = filteredProducts[index];

                          return ListTile(
                            leading: Image.asset(
                              product.image,
                              width: 55,
                              fit: BoxFit.cover,
                            ),
                            title: Text(product.name),
                            subtitle: Text(
                              '${product.price.toStringAsFixed(2)} TL',
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                            ),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: {
                                  'product': product,
                                  'cart': widget.cart,
                                },
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
