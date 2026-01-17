// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/core/services/socket_services.dart';
// import 'package:project_skripsi/core/utils/api_failure.dart';
// import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
// import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
// import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
// import 'package:project_skripsi/features/inventory/presentation/controllers/inventory_controller.dart';
// import 'package:project_skripsi/features/product/domain/entities/product.dart';
// import 'package:project_skripsi/features/product/domain/usecase/create_products.dart';
// import 'package:project_skripsi/features/product/domain/usecase/get_prodict_by_id_usecase.dart';
// import 'package:project_skripsi/features/product/domain/usecase/get_products.dart';
// import 'package:project_skripsi/features/product/domain/usecase/get_products_by_category_and_search_inventory.dart';
// import 'package:project_skripsi/features/product/domain/usecase/update_product.dart';
// import 'package:project_skripsi/features/product/presentation/controller/inventory_controller.dart';

// // Mock classes
// class MockGetProductsAtInventory extends Mock implements GetProductsAtInventory {}
// class MockCreateProduct extends Mock implements CreateProduct {}
// class MockGetProductByIdUsecase extends Mock implements GetProductByIdUsecase {}
// class MockGetProductsByCategoryAndSearchInventory extends Mock implements GetProductsByCategoryAndSearchInventory {}
// class MockGetCategories extends Mock implements GetCategories {}
// class MockUpdateProduct extends Mock implements UpdateProduct {}
// class MockSocketService extends Mock implements SocketService {}

// void main() {
//   late InventoryController controller;
//   late MockGetProductsAtInventory mockGetProducts;
//   late MockCreateProduct mockCreateProduct;
//   late MockGetProductByIdUsecase mockGetProductById;
//   late MockGetProductsByCategoryAndSearchInventory mockGetProductsByCategoryAndSearch;
//   late MockGetCategories mockGetCategories;
//   late MockUpdateProduct mockUpdateProduct;

//   setUp(() {
//     mockGetProducts = MockGetProductsAtInventory();
//     mockCreateProduct = MockCreateProduct();
//     mockGetProductById = MockGetProductByIdUsecase();
//     mockGetProductsByCategoryAndSearch = MockGetProductsByCategoryAndSearchInventory();
//     mockGetCategories = MockGetCategories();
//     mockUpdateProduct = MockUpdateProduct();

//     // Setup GetX
//     Get.testMode = true;
    
//     // Mock initial calls di onInit untuk mencegah error
//     when(() => mockGetProductsByCategoryAndSearch('', '')).thenAnswer((_) async => []);
//     when(() => mockGetCategories()).thenAnswer((_) async => []);

//     controller = InventoryController(
//       mockGetProducts,
//       mockCreateProduct,
//       mockGetProductById,
//       mockGetProductsByCategoryAndSearch,
//       mockGetCategories,
//       mockUpdateProduct,
//     );
//   });

//   tearDown(() {
//     Get.reset();
//   });

//   group('InventoryController - fetch - White Box Testing', () {
    
//     test('harus set isLoading true saat mulai fetch', () async {
//       // Arrange
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category 1'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProducts()).thenAnswer((_) async => mockProducts);

//       // Act
//       final future = controller.fetch();

//       // Assert - White Box: Validasi state management (loading start)
//       expect(controller.isLoading.value, true);

//       await future;
//     });

//     test('harus call getProducts use case', () async {
//       // Arrange
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category 1'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProducts()).thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi dependency call (UseCase → Controller)
//       verify(() => mockGetProducts()).called(1);
//     });

//     test('harus update products list dengan data dari use case', () async {
//       // Arrange
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category 1'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//         InventoryProduct(
//           id: '2',
//           name: 'Product 2',
//           description: 'Desc 2',
//           category: CategoryEntity(id: 'cat2', name: 'Category 2'),
//           price: 20000,
//           stock: 10,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProducts()).thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi state update
//       expect(controller.products.length, equals(2));
//       expect(controller.products[0].name, equals('Product 1'));
//       expect(controller.products[1].name, equals('Product 2'));
//     });

//     test('harus clear errorMessage saat mulai fetch', () async {
//       // Arrange
//       controller.errorMessage.value = 'Previous error';
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category 1'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProducts()).thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi state cleanup
//       expect(controller.errorMessage.value, isNull);
//     });

//     test('harus set errorMessage ketika terjadi exception', () async {
//       // Arrange
//       when(() => mockGetProducts()).thenThrow(Exception('Network error'));

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi catch block
//       expect(controller.errorMessage.value, equals('Gagal memuat produk'));
//     });

//     test('harus set isLoading false setelah selesai', () async {
//       // Arrange
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category 1'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProducts()).thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi loading end di finally block
//       expect(controller.isLoading.value, false);
//     });

//     test('harus set isLoading false meskipun terjadi error', () async {
//       // Arrange
//       when(() => mockGetProducts()).thenThrow(Exception('Network error'));

//       // Act
//       await controller.fetch();

//       // Assert - White Box: Validasi cleanup di finally block
//       expect(controller.isLoading.value, false);
//     });
//   });

//   group('InventoryController - fetchByCategoryAndSearch - White Box Testing', () {
    
//     test('harus call getProductsByCategoryAndSearch dengan parameter yang benar', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';
//       controller.searchInput.value = 'nasi';
      
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Nasi Goreng',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Makanan'),
//           price: 15000,
//           stock: 10,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProductsByCategoryAndSearch('cat1', 'nasi'))
//           .thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetchByCategoryAndSearch();

//       // Assert - White Box: Validasi parameter passing ke use case
//       verify(() => mockGetProductsByCategoryAndSearch('cat1', 'nasi')).called(1);
//     });

//     test('harus update products dengan hasil dari use case', () async {
//       // Arrange
//       controller.selectedCategory.value = '';
//       controller.searchInput.value = '';
      
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProductsByCategoryAndSearch('', ''))
//           .thenAnswer((_) async => mockProducts);

//       // Act
//       await controller.fetchByCategoryAndSearch();

//       // Assert - White Box: Validasi state update
//       expect(controller.products.length, equals(1));
//       expect(controller.products[0].name, equals('Product 1'));
//     });

//     test('harus set isLoading dengan benar', () async {
//       // Arrange
//       final mockProducts = [
//         InventoryProduct(
//           id: '1',
//           name: 'Product 1',
//           description: 'Desc',
//           category: CategoryEntity(id: 'cat1', name: 'Category'),
//           price: 10000,
//           stock: 5,
//           isActive: true,
//         ),
//       ];

//       when(() => mockGetProductsByCategoryAndSearch('', ''))
//           .thenAnswer((_) async => mockProducts);

//       // Act
//       final future = controller.fetchByCategoryAndSearch();
      
//       // Assert - White Box: Validasi loading state
//       expect(controller.isLoading.value, true);
      
//       await future;
      
//       expect(controller.isLoading.value, false);
//     });

//     test('harus set errorMessage ketika exception', () async {
//       // Arrange
//       when(() => mockGetProductsByCategoryAndSearch('', ''))
//           .thenThrow(Exception('API error'));

//       // Act
//       await controller.fetchByCategoryAndSearch();

//       // Assert - White Box: Validasi catch block
//       expect(controller.errorMessage.value, equals('Gagal memuat produk'));
//     });
//   });

//   group('InventoryController - selectCategory - White Box Testing', () {
    
//     test('harus deselect category ketika category sudah dipilih', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';

//       // Act
//       controller.selectCategory('cat1');

//       // Assert - White Box: Validasi if branch (deselect)
//       expect(controller.selectedCategory.value, equals(''));
//     });

//     test('harus select category ketika category berbeda', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';

//       // Act
//       controller.selectCategory('cat2');

//       // Assert - White Box: Validasi else branch (select)
//       expect(controller.selectedCategory.value, equals('cat2'));
//     });

//     test('harus select category ketika belum ada yang dipilih', () async {
//       // Arrange
//       controller.selectedCategory.value = '';

//       // Act
//       controller.selectCategory('cat1');

//       // Assert - White Box: Validasi else branch (select dari empty)
//       expect(controller.selectedCategory.value, equals('cat1'));
//     });
//   });

//   group('InventoryController - submitCreate - White Box Testing', () {
    
//     test('harus set isLoading true saat mulai submit', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';
      
//       final mockProduct = InventoryProduct(
//         id: '1',
//         name: 'New Product',
//         description: 'Description',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 0,
//         isActive: true,
//       );

//       when(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       final future = controller.submitCreate('New Product', 'Description', 10000);

//       // Assert - White Box: Validasi loading start
//       expect(controller.isLoading.value, true);

//       await future;
//     });

//     test('harus call createProduct use case dengan parameter yang benar', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';
//       controller.selectedImage.value = null;
      
//       final mockProduct = InventoryProduct(
//         id: '1',
//         name: 'New Product',
//         description: 'Description',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 0,
//         isActive: true,
//       );

//       when(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitCreate('New Product', 'Description', 10000);

//       // Assert - White Box: Validasi parameter passing
//       verify(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).called(1);
//     });

//     test('harus add product ke products list setelah berhasil create', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';
      
//       final mockProduct = InventoryProduct(
//         id: '1',
//         name: 'New Product',
//         description: 'Description',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 0,
//         isActive: true,
//       );

//       when(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitCreate('New Product', 'Description', 10000);

//       // Assert - White Box: Validasi products.add() di try block
//       expect(controller.products.contains(mockProduct), true);
//     });

//     test('harus set isLoading false setelah selesai', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';
      
//       final mockProduct = InventoryProduct(
//         id: '1',
//         name: 'New Product',
//         description: 'Description',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 0,
//         isActive: true,
//       );

//       when(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitCreate('New Product', 'Description', 10000);

//       // Assert - White Box: Validasi loading end di finally block
//       expect(controller.isLoading.value, false);
//     });

//     test('harus set isLoading false meskipun terjadi error', () async {
//       // Arrange
//       controller.selectedCategory.value = 'cat1';

//       when(() => mockCreateProduct(
//         name: 'New Product',
//         description: 'Description',
//         categoryId: 'cat1',
//         price: 10000,
//         stock: 0,
//         imageFile: null,
//       )).thenThrow(Exception('API error'));

//       // Act
//       await controller.submitCreate('New Product', 'Description', 10000);

//       // Assert - White Box: Validasi cleanup di finally block
//       expect(controller.isLoading.value, false);
//     });
//   });

//   group('InventoryController - submitUpdate - White Box Testing', () {
    
//     test('harus call updateProduct dengan parameter yang benar', () async {
//       // Arrange
//       controller.id.value = '123';
//       controller.nameCtrl.value = 'Updated Name';
//       controller.descCtrl.value = 'Updated Desc';
//       controller.selectedCategory.value = 'cat1';
//       controller.priceCtrl.value = 15000;
//       controller.selectedImage.value = null;

//       final mockProduct = InventoryProduct(
//         id: '123',
//         name: 'Updated Name',
//         description: 'Updated Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 15000,
//         stock: 10,
//         isActive: true,
//       );

//       when(() => mockUpdateProduct(
//         id: '123',
//         name: 'Updated Name',
//         description: 'Updated Desc',
//         categoryId: 'cat1',
//         price: 15000,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitUpdate();

//       // Assert - White Box: Validasi parameter passing ke use case
//       verify(() => mockUpdateProduct(
//         id: '123',
//         name: 'Updated Name',
//         description: 'Updated Desc',
//         categoryId: 'cat1',
//         price: 15000,
//         imageFile: null,
//       )).called(1);
//     });

//     test('harus pass null untuk field yang kosong', () async {
//       // Arrange
//       controller.id.value = '123';
//       controller.nameCtrl.value = '';
//       controller.descCtrl.value = '';
//       controller.selectedCategory.value = '';
//       controller.priceCtrl.value = 0;
//       controller.selectedImage.value = null;

//       final mockProduct = InventoryProduct(
//         id: '123',
//         name: 'Product',
//         description: 'Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 10,
//         isActive: true,
//       );

//       when(() => mockUpdateProduct(
//         id: '123',
//         name: null,
//         description: null,
//         categoryId: null,
//         price: null,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitUpdate();

//       // Assert - White Box: Validasi conditional null check
//       verify(() => mockUpdateProduct(
//         id: '123',
//         name: null,
//         description: null,
//         categoryId: null,
//         price: null,
//         imageFile: null,
//       )).called(1);
//     });

//     test('harus reset form fields setelah sukses update', () async {
//       // Arrange
//       controller.id.value = '123';
//       controller.nameCtrl.value = 'Updated Name';
//       controller.descCtrl.value = 'Updated Desc';
//       controller.selectedCategory.value = 'cat1';
//       controller.priceCtrl.value = 15000;

//       final mockProduct = InventoryProduct(
//         id: '123',
//         name: 'Updated Name',
//         description: 'Updated Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 15000,
//         stock: 10,
//         isActive: true,
//       );

//       when(() => mockUpdateProduct(
//         id: '123',
//         name: 'Updated Name',
//         description: 'Updated Desc',
//         categoryId: 'cat1',
//         price: 15000,
//         imageFile: null,
//       )).thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.submitUpdate();

//       // Assert - White Box: Validasi cleanup di finally block
//       expect(controller.nameCtrl.value, equals(''));
//       expect(controller.descCtrl.value, equals(''));
//       expect(controller.priceCtrl.value, equals(0));
//       expect(controller.selectedImage.value, isNull);
//       expect(controller.categoryIdCtrl.value, equals(''));
//     });

//     test('harus reset form fields meskipun terjadi error', () async {
//       // Arrange
//       controller.id.value = '123';
//       controller.nameCtrl.value = 'Updated Name';
//       controller.descCtrl.value = 'Updated Desc';

//       when(() => mockUpdateProduct(
//         id: any(named: 'id'),
//         name: any(named: 'name'),
//         description: any(named: 'description'),
//         categoryId: any(named: 'categoryId'),
//         price: any(named: 'price'),
//         imageFile: any(named: 'imageFile'),
//       )).thenThrow(ApiFailure('Error'));

//       // Act
//       await controller.submitUpdate();

//       // Assert - White Box: Validasi cleanup di finally block meskipun error
//       expect(controller.nameCtrl.value, equals(''));
//       expect(controller.descCtrl.value, equals(''));
//     });
//   });

//   group('InventoryController - getProductById - White Box Testing', () {
    
//     test('harus call getProductByIdUseCase dengan id yang benar', () async {
//       // Arrange
//       const productId = '123';
      
//       final mockProduct = InventoryProduct(
//         id: productId,
//         name: 'Product',
//         description: 'Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 5,
//         isActive: true,
//       );

//       when(() => mockGetProductById(productId))
//           .thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.getProductById(productId);

//       // Assert - White Box: Validasi parameter passing
//       verify(() => mockGetProductById(productId)).called(1);
//     });

//     test('harus update product state dengan hasil dari use case', () async {
//       // Arrange
//       const productId = '123';
      
//       final mockProduct = InventoryProduct(
//         id: productId,
//         name: 'Product',
//         description: 'Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 5,
//         isActive: true,
//       );

//       when(() => mockGetProductById(productId))
//           .thenAnswer((_) async => mockProduct);

//       // Act
//       await controller.getProductById(productId);

//       // Assert - White Box: Validasi state update
//       expect(controller.product.value, equals(mockProduct));
//       expect(controller.product.value?.name, equals('Product'));
//     });

//     test('harus set isLoading dengan benar', () async {
//       // Arrange
//       const productId = '123';
      
//       final mockProduct = InventoryProduct(
//         id: productId,
//         name: 'Product',
//         description: 'Desc',
//         category: CategoryEntity(id: 'cat1', name: 'Category'),
//         price: 10000,
//         stock: 5,
//         isActive: true,
//       );

//       when(() => mockGetProductById(productId))
//           .thenAnswer((_) async => mockProduct);

//       // Act
//       final future = controller.getProductById(productId);
      
//       // Assert - White Box: Validasi loading state
//       expect(controller.isLoading.value, true);
      
//       await future;
      
//       expect(controller.isLoading.value, false);
//     });

//     test('harus set errorMessage ketika exception', () async {
//       // Arrange
//       const productId = '123';

//       when(() => mockGetProductById(productId))
//           .thenThrow(Exception('Not found'));

//       // Act
//       await controller.getProductById(productId);

//       // Assert - White Box: Validasi catch block
//       expect(controller.errorMessage.value, equals('Gagal memuat produk'));
//     });
//   });

//   group('InventoryController - getCategories - White Box Testing', () {
    
//     test('harus call fetchCategories use case', () async {
//       // Arrange
//       final mockCategories = [
//         CategoryEntity(id: '1', name: 'Makanan'),
//         CategoryEntity(id: '2', name: 'Minuman'),
//       ];

//       when(() => mockGetCategories()).thenAnswer((_) async => mockCategories);

//       // Act
//       await controller.getCategories();

//       // Assert - White Box: Validasi use case call
//       verify(() => mockGetCategories()).called(1);
//     });

//     test('harus update categories list dengan hasil dari use case', () async {
//       // Arrange
//       final mockCategories = [
//         CategoryEntity(id: '1', name: 'Makanan'),
//         CategoryEntity(id: '2', name: 'Minuman'),
//       ];

//       when(() => mockGetCategories()).thenAnswer((_) async => mockCategories);

//       // Act
//       await controller.getCategories();

//       // Assert - White Box: Validasi state update
//       expect(controller.categories.length, equals(2));
//       expect(controller.categories[0].name, equals('Makanan'));
//       expect(controller.categories[1].name, equals('Minuman'));
//     });

//     test('harus set errorMessage ketika exception', () async {
//       // Arrange
//       when(() => mockGetCategories()).thenThrow(Exception('API error'));

//       // Act
//       await controller.getCategories();

//       // Assert - White Box: Validasi catch block
//       expect(controller.errorMessage.value, equals('Gagal memuat kategori'));
//     });
//   });

//   group('InventoryController - clearImage - White Box Testing', () {
    
//     test('harus set selectedImage menjadi null', () {
//       // Arrange
//       controller.selectedImage.value = File('path/to/image.jpg');

//       // Act
//       controller.clearImage();

//       // Assert - White Box: Validasi state reset
//       expect(controller.selectedImage.value, isNull);
//     });
//   });

//   group('InventoryController - setInitialImage - White Box Testing', () {
    
//     test('harus set selectedImage dengan File dari path', () {
//       // Arrange
//       const imagePath = 'path/to/image.jpg';

//       // Act
//       controller.setInitialImage(imagePath);

//       // Assert - White Box: Validasi state update dengan File object
//       expect(controller.selectedImage.value, isNotNull);
//       expect(controller.selectedImage.value?.path, equals(imagePath));
//     });
//   });
// }