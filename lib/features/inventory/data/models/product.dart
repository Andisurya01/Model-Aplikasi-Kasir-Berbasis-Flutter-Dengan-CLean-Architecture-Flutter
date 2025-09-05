import 'package:dio/dio.dart';
import 'package:project_skripsi/features/inventory/domain/entities/category.dart';
import 'package:project_skripsi/features/inventory/domain/entities/product.dart';

class InventoryProductModel extends InventoryProduct {
  InventoryProductModel({
    required super.id,
    super.name,
    super.description,
    super.categoryId,
    super.imageFile,
    super.imageUrl,
    super.price,
    super.stock,
    super.isActive,
    super.createdAt,
    super.updatedAt,
    super.statusCode,
    super.category,
  });

  factory InventoryProductModel.fromJson(Map<String, dynamic> json) {
    return InventoryProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      categoryId: json['categoryId'].toString(),
      imageUrl: json['image'] ,
      price: (json['price'] as num).toInt(),
      stock: (json['stock'] as num).toInt(),
      isActive: json['isActive'] ?? true,
      createdAt:
          json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'])
              : null,
      updatedAt:
          json['updatedAt'] != null
              ? DateTime.tryParse(json['updatedAt'])
              : null,

      statusCode: json['statusCode'],
      category: json['category'] != null
          ? CategoryInventory.fromJson(json['category'])
          : null,
    );
  }

  /// dipakai kalau mau update/create
  Future<FormData> toFormData() async {
    return FormData.fromMap({
      "name": name,
      "description": description,
      "categoryId": categoryId,
      "price": price,
      "stock": stock,
      "isActive": isActive,
      if (imageFile != null)
        "image": await MultipartFile.fromFile(
          imageFile!.path,
          filename: imageFile!.path.split('/').last,
        ),

      // final form = FormData.fromMap({
      //   ...body,
      //   if (imageFile != null)
      //     'image': await MultipartFile.fromFile(
      //       imageFile.path,
      //       filename: imageFile.path.split('/').last,
      //     ),
      // });
    });
  }

  InventoryProduct toEntity() {
    return InventoryProduct(
      id: id,
      name: name ?? "",
      description: description ?? "",
      categoryId: categoryId ?? "",
      imageFile: imageFile,
      imageUrl: imageUrl,
      price: price ?? 0,
      stock: stock,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      statusCode: statusCode,
    );
  }

}
