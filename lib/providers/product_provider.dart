import 'package:flutter/foundation.dart';

import '../data/dummy_products.dart';
import '../models/product.dart';

/// Provider untuk mengelola daftar produk preloved, filter kategori, dan pencarian.
class ProductProvider extends ChangeNotifier {
  final List<Product> _products = List<Product>.unmodifiable(dummyProducts);
  ProductCategory _selectedCategory = ProductCategory.semua;
  String _searchQuery = '';

  List<Product> get allProducts => _products;

  ProductCategory get selectedCategory => _selectedCategory;

  String get searchQuery => _searchQuery;

  /// Daftar produk yang sudah difilter berdasarkan kategori dan kata kunci pencarian.
  List<Product> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();
    return _products.where((product) {
      final matchesCategory = _selectedCategory == ProductCategory.semua ||
          product.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.location.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  /// Mengubah kategori yang dipilih dan memperbarui tampilan.
  void selectCategory(ProductCategory category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  /// Mengubah kata kunci pencarian dan memperbarui tampilan.
  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  /// Menghapus filter pencarian.
  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    notifyListeners();
  }
}
