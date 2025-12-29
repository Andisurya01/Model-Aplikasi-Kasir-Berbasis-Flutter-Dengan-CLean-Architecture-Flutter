import 'dart:io';

import 'package:project_skripsi/features/category/data/models/category_model.dart';

class InventoryProduct {
  final String id;
  final String? name;
  final String? description;
  final String? categoryId;
  final File? imageFile;
  final String? imageUrl;
  final int? price;
  final int? stock;
  final bool? isActive;
  final int? statusCode;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final CategoryModel? category;

  InventoryProduct({
    required this.id,
    this.name,
    this.description,
    this.categoryId,
    this.imageFile,
    this.imageUrl,
    this.price,
    this.stock,
    this.isActive,
    this.statusCode,
    this.createdAt,
    this.updatedAt,
    this.category,
  });
}
