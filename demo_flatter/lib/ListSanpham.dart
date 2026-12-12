import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ListSanpham extends StatefulWidget {
  const ListSanpham({super.key});

  @override
  State<ListSanpham> createState() => _ListSanphamState();
}

class _ListSanphamState extends State<ListSanpham> {
  static const _pageSize = 8;
  static final _productsUri = Uri.https('fakestoreapi.com', '/products');

  final ScrollController _scrollController = ScrollController();
  late Future<List<_Product>> _productsFuture;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _productsFuture = _fetchProducts();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<List<_Product>> _fetchProducts() async {
    final response = await http.get(_productsUri);
    if (response.statusCode != 200) {
      throw Exception('Không tải được sản phẩm (HTTP ${response.statusCode}).');
    }

    final Object? decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw const FormatException('Dữ liệu sản phẩm không hợp lệ.');
    }

    return decoded.map((item) {
      if (item is! Map) {
        throw const FormatException('Thông tin sản phẩm không hợp lệ.');
      }
      return _Product.fromJson(Map<String, dynamic>.from(item));
    }).toList();
  }

  void _loadProductsAgain() {
    setState(() {
      _currentPage = 0;
      _productsFuture = _fetchProducts();
    });
  }

  void _changePage(int page) {
    setState(() => _currentPage = page);
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        actions: [
          IconButton(
            onPressed: _loadProductsAgain,
            tooltip: 'Tải lại',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<List<_Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Không thể tải danh sách sản phẩm.'),
                    const SizedBox(height: 8),
                    Text('${snapshot.error}', textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _loadProductsAgain,
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            );
          }

          final products = snapshot.data;
          if (products == null || products.isEmpty) {
            return const Center(child: Text('Không có sản phẩm.'));
          }

          final pageCount = (products.length / _pageSize).ceil();
          final startIndex = _currentPage * _pageSize;
          final pageProducts = products.skip(startIndex).take(_pageSize);

          return Column(
            children: [
              Expanded(
                child: Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  child: GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: pageProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.68,
                        ),
                    itemBuilder: (context, index) {
                      return _ProductCard(
                        product: pageProducts.elementAt(index),
                      );
                    },
                  ),
                ),
              ),
              SafeArea(
                top: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: _currentPage > 0
                          ? () => _changePage(_currentPage - 1)
                          : null,
                      tooltip: 'Trang trước',
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Text('Trang ${_currentPage + 1} / $pageCount'),
                    IconButton(
                      onPressed: _currentPage < pageCount - 1
                          ? () => _changePage(_currentPage + 1)
                          : null,
                      tooltip: 'Trang tiếp',
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final _Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.network(
                  product.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported_outlined, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              product.category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(
                color: Colors.indigo,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Product {
  const _Product({
    required this.title,
    required this.price,
    required this.category,
    required this.image,
  });

  final String title;
  final double price;
  final String category;
  final String image;

  factory _Product.fromJson(Map<String, dynamic> json) {
    return _Product(
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      category: json['category'] as String,
      image: json['image'] as String,
    );
  }
}
