import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
import 'package:project_skripsi/features/category/domain/usecase/create_category.dart';
import 'package:project_skripsi/features/category/domain/usecase/update_category.dart';
import 'package:project_skripsi/features/category/presentation/controllers/category_controller.dart';

class MockGetCategories extends Mock implements GetCategories {}
class MockCreateCategory extends Mock implements CreateCategory {}
class MockUpdateCategory extends Mock implements UpdateCategory {}

void main() {
  late CategoryController controller;
  late MockGetCategories mockGetCategories;
  late MockCreateCategory mockCreateCategory;
  late MockUpdateCategory mockUpdateCategory;

  setUp(() {
    mockGetCategories = MockGetCategories();
    mockCreateCategory = MockCreateCategory();
    mockUpdateCategory = MockUpdateCategory();

    // Mock initial fetch untuk mencegah API call di onInit
    when(() => mockGetCategories.call()).thenAnswer((_) async => []);

    controller = CategoryController(
      mockGetCategories,
      mockUpdateCategory,
      mockCreateCategory,
    );
  });

  tearDown(() {
    Get.reset();
  });

  group('CategoryController - fetchCategories - White Box Testing', () {
    test('harus set isLoading true saat mulai fetch', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
      ];

      when(() => mockGetCategories.call())
          .thenAnswer((_) async => mockCategories);

      // Act
      final future = controller.fetchCategories();

      // Assert - White Box: Validasi state management (loading start)
      expect(controller.isLoading.value, true);

      await future;
    });

    test('harus call getCategories use case', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
      ];

      when(() => mockGetCategories.call())
          .thenAnswer((_) async => mockCategories);

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi dependency call (UseCase → Controller)
      verify(() => mockGetCategories.call()).called(1);
    });

    test('harus update categories list dengan data dari use case', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
        CategoryEntity(id: '2', name: 'Minuman'),
      ];

      when(() => mockGetCategories.call())
          .thenAnswer((_) async => mockCategories);

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi state update
      expect(controller.categories.length, equals(2));
      expect(controller.categories[0].name, equals('Makanan'));
      expect(controller.categories[1].name, equals('Minuman'));
    });

    test('harus set selectedCategory ke first category jika categories tidak kosong', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
        CategoryEntity(id: '2', name: 'Minuman'),
      ];

      when(() => mockGetCategories.call())
          .thenAnswer((_) async => mockCategories);

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi conditional branch (categories not empty)
      expect(controller.selectedCategory.value, equals('1'));
    });

    test('harus tidak set selectedCategory jika categories kosong', () async {
      // Arrange
      when(() => mockGetCategories.call()).thenAnswer((_) async => []);

      controller.selectedCategory.value = 'existing-value';

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi conditional branch (categories empty)
      expect(controller.selectedCategory.value, equals('existing-value'));
    });

    test('harus set isLoading false setelah selesai', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
      ];

      when(() => mockGetCategories.call())
          .thenAnswer((_) async => mockCategories);

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi loading end
      expect(controller.isLoading.value, false);
    });

    test('harus set isLoading false meskipun terjadi error', () async {
      // Arrange
      when(() => mockGetCategories.call())
          .thenThrow(Exception('Network error'));

      // Act
      await controller.fetchCategories();

      // Assert - White Box: Validasi cleanup di finally block
      expect(controller.isLoading.value, false);
    });
  });

  group('CategoryController - fetchCreateCategory - White Box Testing', () {
    test('harus call createCategory use case dengan parameter yang benar', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '3', name: 'Snack');

      when(() => mockCreateCategory.call(any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => []);

      // Act
      await controller.fetchCreateCategory('Snack');

      // Assert - White Box: Validasi use case call
      verify(() => mockCreateCategory.call('Snack')).called(1);
    });

    test('harus call fetchCategories setelah create berhasil', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '3', name: 'Snack');

      when(() => mockCreateCategory.call(any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => [mockCategory]);

      // Act
      await controller.fetchCreateCategory('Snack');

      // Assert - White Box: Validasi refresh data setelah create
      verify(() => mockGetCategories.call()).called(greaterThan(0));
    });

    test('harus set isAddCategory false setelah create berhasil', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '3', name: 'Snack');

      when(() => mockCreateCategory.call(any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => []);

      controller.isAddCategory.value = true;

      // Act
      await controller.fetchCreateCategory('Snack');

      // Assert - White Box: Validasi state reset
      expect(controller.isAddCategory.value, false);
    });

    test('harus handle ApiFailure dengan benar', () async {
      // Arrange
      when(() => mockCreateCategory.call(any()))
          .thenThrow(ApiFailure('Category already exists', statusCode: 409));

      controller.isAddCategory.value = true;

      // Act
      await controller.fetchCreateCategory('Snack');

      // Assert - White Box: Validasi error handling (tidak crash)
      expect(controller.isAddCategory.value, true); // Tetap true karena gagal
    });

    test('harus handle unexpected exception', () async {
      // Arrange
      when(() => mockCreateCategory.call(any()))
          .thenThrow(Exception('Unexpected error'));

      controller.isAddCategory.value = true;

      // Act
      await controller.fetchCreateCategory('Snack');

      // Assert - White Box: Validasi fallback error handling
      expect(controller.isAddCategory.value, true);
    });
  });

  group('CategoryController - fetchUpdateCategory - White Box Testing', () {
    test('harus call updateCategory use case dengan kedua parameter', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '1', name: 'Makanan Ringan');

      when(() => mockUpdateCategory.call(any(), any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => []);

      // Act
      await controller.fetchUpdateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi parameter passing
      verify(() => mockUpdateCategory.call('1', 'Makanan Ringan')).called(1);
    });

    test('harus call fetchCategories setelah update berhasil', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '1', name: 'Makanan Ringan');

      when(() => mockUpdateCategory.call(any(), any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => [mockCategory]);

      // Act
      await controller.fetchUpdateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi refresh data setelah update
      verify(() => mockGetCategories.call()).called(greaterThan(0));
    });

    test('harus set isEditCategory false setelah update berhasil', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '1', name: 'Makanan Ringan');

      when(() => mockUpdateCategory.call(any(), any()))
          .thenAnswer((_) async => mockCategory);
      when(() => mockGetCategories.call()).thenAnswer((_) async => []);

      controller.isEditCategory.value = true;

      // Act
      await controller.fetchUpdateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi state reset
      expect(controller.isEditCategory.value, false);
    });

    test('harus handle ApiFailure dengan benar', () async {
      // Arrange
      when(() => mockUpdateCategory.call(any(), any()))
          .thenThrow(ApiFailure('Category not found', statusCode: 404));

      controller.isEditCategory.value = true;

      // Act
      await controller.fetchUpdateCategory('999', 'Invalid');

      // Assert - White Box: Validasi error handling
      expect(controller.isEditCategory.value, true); // Tetap true karena gagal
    });
  });

  group('CategoryController - selectCategory - White Box Testing', () {
    test('harus update selectedCategory value', () {
      // Arrange
      controller.selectedCategory.value = '1';

      // Act
      controller.selectCategory('2');

      // Assert - White Box: Validasi state update
      expect(controller.selectedCategory.value, equals('2'));
    });

    test('harus accept same categoryId', () {
      // Arrange
      controller.selectedCategory.value = '1';

      // Act
      controller.selectCategory('1');

      // Assert - White Box: Validasi idempotent operation
      expect(controller.selectedCategory.value, equals('1'));
    });
  });
}