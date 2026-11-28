import 'package:flutter/material.dart';

/// Kategori produk yang tersedia di LAPAKOS.
enum ProductCategory {
  semua('Semua', Icons.grid_view_rounded),
  elektronik('Elektronik', Icons.electrical_services_rounded),
  kamar('Kamar', Icons.bed_rounded),
  sepatu('Sepatu', Icons.ice_skating_rounded),
  pakaian('Pakaian', Icons.checkroom_rounded);

  const ProductCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Model data produk preloved untuk Tahap 1 (data dummy lokal).
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.condition,
    required this.location,
    required this.category,
    required this.imageUrl,
    this.placeholderColor = const Color(0xFFF3E2DF),
  });

  final String id;
  final String name;
  final int price;
  final String condition;
  final String location;
  final ProductCategory category;
  final String imageUrl;
  final Color placeholderColor;

  /// Format harga ke Rupiah tanpa package tambahan.
  String get formattedPrice {
    final digits = price.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final positionFromEnd = digits.length - i;
      buffer.write(digits[i]);
      if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }
}

