import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/inventory/domain/entities/product.dart';
import 'package:project_skripsi/features/inventory/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/add_stock.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/change_status_active.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/create_products.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_prodict_by_id_usecase.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/get_products_by_category_and_search_inventory.dart';
import 'package:project_skripsi/features/inventory/domain/usecase/update_product.dart';

// Mock Repository
class MockProductRepository extends Mock implements ProductRepositoryInventory {}
class FakeInventoryProduct extends Fake implements InventoryProduct {}

void main() {
  late MockProductRepository mockRepository;

  setUpAll(() {
    registerFallbackValue(FakeInventoryProduct());
  });

  setUp(() {
    mockRepository = MockProductRepository();
  });

  // ========================================
  // TEST 1: GetProductsAtInventory
  // ========================================
  group('GetProductsAtInventory - White Box Testing', () {
    late GetProductsAtInventory useCase;

    setUp(() {
      useCase = GetProductsAtInventory(mockRepository);
    });

    test('harus delegate call ke repository.getProducts()', () async {
      // Arrange
      final mockProducts = [
        InventoryProduct(
          id: '1',
          name: 'Product 1',
          description: 'Desc',
          categoryId: 'cat1',
          price: 10000,
          stock: 5,
          isActive: true,
        ),
      ];

      when(() => mockRepository.getProducts())
          .thenAnswer((_) async => mockProducts);

      // Act
      final result = await useCase();

      // Assert - White Box: Validasi dependency ke repository
      verify(() => mockRepository.getProducts()).called(1);
      expect(result, equals(mockProducts));
    });
  });

  // ========================================
  // TEST 2: CreateProduct
  // ========================================
  group('CreateProduct - White Box Testing', () {
    late CreateProduct useCase;

    setUp(() {
      useCase = CreateProduct(mockRepository);
    });

    test('harus pass semua parameter ke repository.createProduct()', () async {
      // Arrange
      const name = 'New Product';
      const description = 'Desc';
      const categoryId = 'cat1';
      const price = 15000;
      const stock = 0;

      final mockProduct = InventoryProduct(
        id: '1',
        name: name,
        description: description,
        categoryId: 'cat1',
        price: price,
        stock: stock,
        isActive: true,
      );

      when(() => mockRepository.createProduct(
            name: name,
            description: description,
            categoryId: categoryId,
            price: price,
            stock: stock,
            imageFile: null,
          )).thenAnswer((_) async => mockProduct);

      // Act
      final result = await useCase(
        name: name,
        description: description,
        categoryId: categoryId,
        price: price,
        stock: stock,
      );

      // Assert - White Box: Validasi parameter forwarding
      verify(() => mockRepository.createProduct(
            name: name,
            description: description,
            categoryId: categoryId,
            price: price,
            stock: stock,
            imageFile: null,
          )).called(1);
      expect(result, equals(mockProduct));
    });
  });

  // ========================================
  // TEST 3: GetProductByIdUsecase
  // ========================================
  group('GetProductByIdUsecase - White Box Testing', () {
    late GetProductByIdUsecase useCase;

    setUp(() {
      useCase = GetProductByIdUsecase(mockRepository);
    });

    test('harus delegate call ke repository.getProductById() dengan id', () async {
      // Arrange
      const productId = '123';
      final mockProduct = InventoryProduct(
        id: productId,
        name: 'Product',
        description: 'Desc',
        categoryId: 'cat1',
        price: 10000,
        stock: 5,
        isActive: true,
      );

      when(() => mockRepository.getProductById(productId))
          .thenAnswer((_) async => mockProduct);

      // Act
      final result = await useCase(productId);

      // Assert - White Box: Validasi parameter id diteruskan
      verify(() => mockRepository.getProductById(productId)).called(1);
      expect(result.id, equals(productId));
    });
  });

  // ========================================
  // TEST 4: UpdateProduct
  // ========================================
  group('UpdateProduct - White Box Testing', () {
    late UpdateProduct useCase;

    setUp(() {
      useCase = UpdateProduct(mockRepository);
    });

    test('harus construct InventoryProduct entity dan pass ke repository', () async {
      // Arrange
      const id = '123';
      const name = 'Updated';
      const price = 20000;

      final mockProduct = InventoryProduct(
        id: id,
        name: name,
        description: null,
        categoryId: null,
        price: price,
        imageFile: null,
      );

      when(() => mockRepository.updateProduct(any()))
          .thenAnswer((_) async => mockProduct);

      // Act
      await useCase(
        id: id,
        name: name,
        price: price,
      );

      // Assert - White Box: Validasi entity construction di UseCase
      final captured = verify(() => mockRepository.updateProduct(captureAny()))
          .captured
          .single as InventoryProduct;
      
      expect(captured.id, equals(id));
      expect(captured.name, equals(name));
      expect(captured.price, equals(price));
    });

    test('harus pass null untuk optional parameters yang tidak diisi', () async {
      // Arrange
      const id = '123';

      final mockProduct = InventoryProduct(
        id: id,
        name: null,
        description: null,
        categoryId: null,
        price: null,
        imageFile: null,
      );

      when(() => mockRepository.updateProduct(any()))
          .thenAnswer((_) async => mockProduct);

      // Act
      await useCase(id: id);

      // Assert - White Box: Validasi null handling untuk optional params
      final captured = verify(() => mockRepository.updateProduct(captureAny()))
          .captured
          .single as InventoryProduct;
      
      expect(captured.name, isNull);
      expect(captured.description, isNull);
      expect(captured.categoryId, isNull);
      expect(captured.price, isNull);
    });
  });

  // ========================================
  // TEST 5: GetProductsByCategoryAndSearchInventory
  // ========================================
  group('GetProductsByCategoryAndSearchInventory - White Box Testing', () {
    late GetProductsByCategoryAndSearchInventory useCase;

    setUp(() {
      useCase = GetProductsByCategoryAndSearchInventory(mockRepository);
    });

    test('harus pass category dan searchQuery ke repository', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';
      final mockProducts = [
        InventoryProduct(
          id: '1',
          name: 'Nasi Goreng',
          description: 'Desc',
          categoryId: 'cat1',
          price: 15000,
          stock: 10,
          isActive: true,
        ),
      ];

      when(() => mockRepository.getProductsByCategoryAndSearchInventory(
            category,
            searchQuery,
          )).thenAnswer((_) async => mockProducts);

      // Act
      final result = await useCase(category, searchQuery);

      // Assert - White Box: Validasi kedua parameter diteruskan
      verify(() => mockRepository.getProductsByCategoryAndSearchInventory(
            category,
            searchQuery,
          )).called(1);
      expect(result, equals(mockProducts));
    });
  });

  // ========================================
  // TEST 6: AddStockUseCase
  // ========================================
  group('AddStockUseCase - White Box Testing', () {
    late AddStockUseCase useCase;

    setUp(() {
      useCase = AddStockUseCase(mockRepository);
    });

    test('harus delegate id dan quantityToAdd ke repository.addStock()', () async {
      // Arrange
      const productId = '123';
      const quantityToAdd = 10;
      final mockProduct = InventoryProduct(
        id: productId,
        name: 'Product',
        description: 'Desc',
        categoryId: 'cat1',
        price: 10000,
        stock: 20,
        isActive: true,
      );

      when(() => mockRepository.addStock(productId, quantityToAdd))
          .thenAnswer((_) async => mockProduct);

      // Act
      final result = await useCase(productId, quantityToAdd);

      // Assert - White Box: Validasi parameter passing
      verify(() => mockRepository.addStock(productId, quantityToAdd)).called(1);
      expect(result, equals(mockProduct));
    });
  });

  // ========================================
  // TEST 7: ChangeStatusActive
  // ========================================
  group('ChangeStatusActive - White Box Testing', () {
    late ChangeStatusActive useCase;

    setUp(() {
      useCase = ChangeStatusActive(mockRepository);
    });

    test('harus delegate id ke repository.changeStatus()', () async {
      // Arrange
      const productId = '123';
      final mockProduct = InventoryProduct(
        id: productId,
        name: 'Product',
        description: 'Desc',
        categoryId: 'cat1',
        price: 10000,
        stock: 5,
        isActive: false,
      );

      when(() => mockRepository.changeStatus(productId))
          .thenAnswer((_) async => mockProduct);

      // Act
      final result = await useCase(productId);

      // Assert - White Box: Validasi repository call
      verify(() => mockRepository.changeStatus(productId)).called(1);
      expect(result, equals(mockProduct));
    });
  });
}