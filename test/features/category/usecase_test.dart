import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/category/domain/entities/category_entity.dart';
import 'package:project_skripsi/features/category/domain/repositories/category_repository.dart';
import 'package:project_skripsi/features/category/domain/usecase/get_categories.dart';
import 'package:project_skripsi/features/category/domain/usecase/create_category.dart';
import 'package:project_skripsi/features/category/domain/usecase/update_category.dart';

class MockCategoryRepository extends Mock implements CategoryRepository {}

void main() {
  late MockCategoryRepository mockRepository;

  setUp(() {
    mockRepository = MockCategoryRepository();
  });

  // ========================================
  // GetCategories Use Case
  // ========================================
  group('GetCategories UseCase - White Box Testing', () {
    late GetCategories usecase;

    setUp(() {
      usecase = GetCategories(mockRepository);
    });

    test('harus call repository.fetchCategories', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
        CategoryEntity(id: '2', name: 'Minuman'),
      ];

      when(() => mockRepository.fetchCategories())
          .thenAnswer((_) async => mockCategories);

      // Act
      await usecase.call();

      // Assert - White Box: Validasi dependency call
      verify(() => mockRepository.fetchCategories()).called(1);
    });

    test('harus return list CategoryEntity dari repository', () async {
      // Arrange
      final mockCategories = [
        CategoryEntity(id: '1', name: 'Makanan'),
        CategoryEntity(id: '2', name: 'Minuman'),
      ];

      when(() => mockRepository.fetchCategories())
          .thenAnswer((_) async => mockCategories);

      // Act
      final result = await usecase.call();

      // Assert - White Box: Validasi data flow (Repository → UseCase)
      expect(result, equals(mockCategories));
      expect(result.length, equals(2));
      expect(result[0].name, equals('Makanan'));
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.fetchCategories())
          .thenThrow(Exception('Database error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call(),
        throwsException,
      );
    });

    test('harus return empty list jika repository return empty', () async {
      // Arrange
      when(() => mockRepository.fetchCategories())
          .thenAnswer((_) async => []);

      // Act
      final result = await usecase.call();

      // Assert - White Box: Validasi edge case (empty data)
      expect(result, isEmpty);
    });
  });

  // ========================================
  // CreateCategory Use Case
  // ========================================
  group('CreateCategory UseCase - White Box Testing', () {
    late CreateCategory usecase;

    setUp(() {
      usecase = CreateCategory(mockRepository);
    });

    test('harus call repository.createCategory dengan parameter yang benar', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '3', name: 'Snack');

      when(() => mockRepository.createCategory(any()))
          .thenAnswer((_) async => mockCategory);

      // Act
      await usecase.call('Snack');

      // Assert - White Box: Validasi parameter passing
      verify(() => mockRepository.createCategory('Snack')).called(1);
    });

    test('harus return CategoryEntity dari repository', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '3', name: 'Snack');

      when(() => mockRepository.createCategory(any()))
          .thenAnswer((_) async => mockCategory);

      // Act
      final result = await usecase.call('Snack');

      // Assert - White Box: Validasi data flow (Repository → UseCase)
      expect(result, equals(mockCategory));
      expect(result.name, equals('Snack'));
      expect(result.id, equals('3'));
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.createCategory(any()))
          .thenThrow(Exception('Duplicate category'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('Snack'),
        throwsException,
      );
    });
  });

  // ========================================
  // UpdateCategory Use Case
  // ========================================
  group('UpdateCategory UseCase - White Box Testing', () {
    late UpdateCategory usecase;

    setUp(() {
      usecase = UpdateCategory(mockRepository);
    });

    test('harus call repository.updateCategory dengan kedua parameter', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '1', name: 'Makanan Ringan');

      when(() => mockRepository.updateCategory(any(), any()))
          .thenAnswer((_) async => mockCategory);

      // Act
      await usecase.call('1', 'Makanan Ringan');

      // Assert - White Box: Validasi parameter passing (id + name)
      verify(() => mockRepository.updateCategory('1', 'Makanan Ringan'))
          .called(1);
    });

    test('harus return CategoryEntity dari repository', () async {
      // Arrange
      final mockCategory = CategoryEntity(id: '1', name: 'Makanan Ringan');

      when(() => mockRepository.updateCategory(any(), any()))
          .thenAnswer((_) async => mockCategory);

      // Act
      final result = await usecase.call('1', 'Makanan Ringan');

      // Assert - White Box: Validasi data flow (Repository → UseCase)
      expect(result, equals(mockCategory));
      expect(result.id, equals('1'));
      expect(result.name, equals('Makanan Ringan'));
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.updateCategory(any(), any()))
          .thenThrow(Exception('Category not found'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('999', 'Invalid'),
        throwsException,
      );
    });
  });
}