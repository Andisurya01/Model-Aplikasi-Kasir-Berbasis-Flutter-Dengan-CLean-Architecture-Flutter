import 'package:dio/dio.dart';
import 'package:project_skripsi/features/category/data/models/category_model.dart';
import '../../domain/entities/product.dart';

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
          ? CategoryModel.fromJson(json['category'])
          : null,
    );
  }

  Future<FormData> toFormData() async {
  try {
    final map = <String, dynamic>{
      "name": name ?? '',
      "description": description ?? '',
      "categoryId": categoryId ?? '',
      "price": price ?? 0,
      "stock": stock ?? 0,
      "isActive": isActive ?? true,
    };

    // Tambahkan image jika ada
    if (imageFile != null) {
      final fileName = imageFile!.path.split('/').last;
      map["image"] = await MultipartFile.fromFile(
        imageFile!.path,
        filename: fileName,
        // Tambahkan content type jika diperlukan
        // contentType: MediaType('image', 'jpeg'),
      );
      print('Image added to FormData: $fileName');
    } else {
      print('No image file or file does not exist');
    }

    print('ini map ${map}');

    return FormData.fromMap(map);
  } catch (e) {
    print('Error creating FormData: $e');
    rethrow;
  }
}
// if (imageFile != null)
//         "image": await MultipartFile.fromFile(
//           imageFile!.path,
//           filename: imageFile!.path.split('/').last,
//         ),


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
