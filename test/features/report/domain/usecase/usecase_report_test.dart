// ========================================
// WHITE BOX TESTING - REPORT USE CASES
// test/features/report/domain/usecases/
// ========================================
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/repositories/report_repository.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_best_seller_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_slow_moving_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_top_products_by_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_non_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_summary_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_total_revenue.dart';

class MockReportRepository extends Mock implements ReportRepository {}

void main() {
  late MockReportRepository mockRepository;

  setUp(() {
    mockRepository = MockReportRepository();
  });

  // ========================================
  // 1. GetCashRevenue Use Case
  // ========================================
  group('GetCashRevenue UseCase - White Box Testing', () {
    late GetCashRevenue usecase;

    setUp(() {
      usecase = GetCashRevenue(mockRepository);
    });

    test('harus call repository.getCashRevenue dengan params yang benar', () async {
      // Arrange
      final mockResult = ReportEntity(
        totalRevenue: 500000,
        totalTransactions: 25,
      );

      when(() => mockRepository.getCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi method call
      verify(() => mockRepository.getCashRevenue('2024-01-01', '2024-01-31'))
          .called(1);
    });

    test('harus return ReportEntity dari repository', () async {
      // Arrange
      final mockResult = ReportEntity(
        totalRevenue: 500000,
        totalTransactions: 25,
      );

      when(() => mockRepository.getCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi data flow
      expect(result, equals(mockResult));
      expect(result.totalRevenue, equals(500000));
      expect(result.totalTransactions, equals(25));
    });

    test('harus support null parameters', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 1000000);

      when(() => mockRepository.getCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      await usecase.call(null, null);

      // Assert - White Box: Validasi nullable params
      verify(() => mockRepository.getCashRevenue(null, null)).called(1);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getCashRevenue(any(), any()))
          .thenThrow(Exception('Repository error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('2024-01-01', '2024-01-31'),
        throwsException,
      );
    });
  });

  // ========================================
  // 2. GetNonCashRevenue Use Case
  // ========================================
  group('GetNonCashRevenue UseCase - White Box Testing', () {
    late GetNonCashRevenue usecase;

    setUp(() {
      usecase = GetNonCashRevenue(mockRepository);
    });

    test('harus call repository.getNonCashRevenue dengan params yang benar', () async {
      // Arrange
      final mockResult = ReportEntity(
        totalRevenue: 750000,
        totalTransactions: 30,
      );

      when(() => mockRepository.getNonCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi method call
      verify(() => mockRepository.getNonCashRevenue('2024-01-01', '2024-01-31'))
          .called(1);
    });

    test('harus return ReportEntity dari repository', () async {
      // Arrange
      final mockResult = ReportEntity(
        totalRevenue: 750000,
        totalTransactions: 30,
      );

      when(() => mockRepository.getNonCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi data flow
      expect(result, equals(mockResult));
      expect(result.totalRevenue, equals(750000));
      expect(result.totalTransactions, equals(30));
    });

    test('harus support null parameters', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 500000);

      when(() => mockRepository.getNonCashRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      await usecase.call(null, null);

      // Assert - White Box: Validasi nullable params
      verify(() => mockRepository.getNonCashRevenue(null, null)).called(1);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getNonCashRevenue(any(), any()))
          .thenThrow(Exception('Network error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('2024-01-01', '2024-01-31'),
        throwsException,
      );
    });
  });

  // ========================================
  // 3. GetTopProductsByRevenue Use Case
  // ========================================
  group('GetTopProductsByRevenue UseCase - White Box Testing', () {
    late GetTopProductsByRevenue usecase;

    setUp(() {
      usecase = GetTopProductsByRevenue(mockRepository);
    });

    test('harus call repository dengan semua params yang benar', () async {
      // Arrange
      final mockResult = [
        ReportEntity(
          productName: 'Kopi',
          totalRevenue: 300000,
          totalQuantity: 20,
        ),
      ];

      when(() => mockRepository.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => mockResult);

      // Act
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 10,
        skip: 0,
      );

      // Assert - White Box: Validasi all params
      verify(() => mockRepository.getTopProductsByRevenue(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: 10,
            skip: 0,
          )).called(1);
    });

    test('harus return list dari repository', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Kopi', totalRevenue: 300000, totalQuantity: 20),
        ReportEntity(productName: 'Teh', totalRevenue: 200000, totalQuantity: 15),
      ];

      when(() => mockRepository.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi list return
      expect(result, equals(mockResult));
      expect(result.length, equals(2));
      expect(result[0].productName, equals('Kopi'));
      expect(result[1].productName, equals('Teh'));
    });

    test('harus support optional take dan skip params', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Kopi', totalRevenue: 300000),
      ];

      when(() => mockRepository.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => mockResult);

      // Act - tanpa take dan skip
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi optional params
      verify(() => mockRepository.getTopProductsByRevenue(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: null,
            skip: null,
          )).called(1);
    });

    test('harus return empty list jika repository return empty', () async {
      // Arrange
      when(() => mockRepository.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => []);

      // Act
      final result = await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi empty list
      expect(result, isEmpty);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenThrow(Exception('Database error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsException,
      );
    });
  });

  // ========================================
  // 4. GetBestSellerProducts Use Case
  // ========================================
  group('GetBestSellerProducts UseCase - White Box Testing', () {
    late GetBestSellerProducts usecase;

    setUp(() {
      usecase = GetBestSellerProducts(mockRepository);
    });

    test('harus call repository dengan params yang benar', () async {
      // Arrange
      final mockResult = [
        ReportEntity(
          productName: 'Kopi',
          totalQuantity: 50,
          totalRevenue: 750000,
        ),
      ];

      when(() => mockRepository.getBestSellerProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 5,
      );

      // Assert - White Box: Validasi params
      verify(() => mockRepository.getBestSellerProducts(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: 5,
          )).called(1);
    });

    test('harus return list sorted by quantity dari repository', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Kopi', totalQuantity: 50),
        ReportEntity(productName: 'Teh', totalQuantity: 30),
        ReportEntity(productName: 'Roti', totalQuantity: 20),
      ];

      when(() => mockRepository.getBestSellerProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data flow
      expect(result.length, equals(3));
      expect(result[0].totalQuantity, equals(50)); // Highest
      expect(result[1].totalQuantity, equals(30));
      expect(result[2].totalQuantity, equals(20)); // Lowest
    });

    test('harus support optional take param', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Kopi', totalQuantity: 50),
      ];

      when(() => mockRepository.getBestSellerProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act - tanpa take
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi optional param
      verify(() => mockRepository.getBestSellerProducts(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: null,
          )).called(1);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getBestSellerProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenThrow(Exception('Query error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsException,
      );
    });
  });

  // ========================================
  // 5. GetSlowMovingProducts Use Case
  // ========================================
  group('GetSlowMovingProducts UseCase - White Box Testing', () {
    late GetSlowMovingProducts usecase;

    setUp(() {
      usecase = GetSlowMovingProducts(mockRepository);
    });

    test('harus call repository dengan params yang benar', () async {
      // Arrange
      final mockResult = [
        ReportEntity(
          productName: 'Produk A',
          totalQuantity: 2,
          status: 'slow_moving',
        ),
      ];

      when(() => mockRepository.getSlowMovingProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 10,
      );

      // Assert - White Box: Validasi params
      verify(() => mockRepository.getSlowMovingProducts(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: 10,
          )).called(1);
    });

    test('harus return list produk slow moving dari repository', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Produk A', totalQuantity: 2),
        ReportEntity(productName: 'Produk B', totalQuantity: 1),
        ReportEntity(productName: 'Produk C', totalQuantity: 0),
      ];

      when(() => mockRepository.getSlowMovingProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data flow
      expect(result.length, equals(3));
      expect(result[0].totalQuantity, lessThanOrEqualTo(2));
      expect(result[1].totalQuantity, lessThanOrEqualTo(2));
      expect(result[2].totalQuantity, lessThanOrEqualTo(2));
    });

    test('harus support optional take param', () async {
      // Arrange
      final mockResult = [
        ReportEntity(productName: 'Produk A', totalQuantity: 1),
      ];

      when(() => mockRepository.getSlowMovingProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenAnswer((_) async => mockResult);

      // Act - tanpa take
      await usecase.call(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi optional param
      verify(() => mockRepository.getSlowMovingProducts(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: null,
          )).called(1);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getSlowMovingProducts(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
          )).thenThrow(Exception('Connection error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsException,
      );
    });
  });

  // ========================================
  // 6. GetSummaryRevenue Use Case
  // ========================================
  group('GetSummaryRevenue UseCase - White Box Testing', () {
    late GetSummaryRevenue usecase;

    setUp(() {
      usecase = GetSummaryRevenue(mockRepository);
    });

    test('harus call repository dengan required params', () async {
      // Arrange
      final mockResult = [
        ReportEntity(
          date: DateTime.parse('2024-01-01'),
          totalRevenue: 100000,
          totalTransactions: 5,
          totalQuantity: 10,
        ),
      ];

      when(() => mockRepository.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenAnswer((_) async => mockResult);

      // Act
      await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi params
      verify(() => mockRepository.getSummaryRevenue(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
          )).called(1);
    });

    test('harus return list summary per date dari repository', () async {
      // Arrange
      final mockResult = [
        ReportEntity(
          date: DateTime.parse('2024-01-01'),
          totalRevenue: 100000,
          totalTransactions: 5,
        ),
        ReportEntity(
          date: DateTime.parse('2024-01-02'),
          totalRevenue: 150000,
          totalTransactions: 7,
        ),
        ReportEntity(
          date: DateTime.parse('2024-01-03'),
          totalRevenue: 200000,
          totalTransactions: 10,
        ),
      ];

      when(() => mockRepository.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call('2024-01-01', '2024-01-03');

      // Assert - White Box: Validasi list summary
      expect(result.length, equals(3));
      expect(result[0].date, equals(DateTime.parse('2024-01-01')));
      expect(result[0].totalRevenue, equals(100000));
      expect(result[1].totalRevenue, equals(150000));
      expect(result[2].totalRevenue, equals(200000));
    });

    test('harus return empty list jika tidak ada data di range tersebut', () async {
      // Arrange
      when(() => mockRepository.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenAnswer((_) async => []);

      // Act
      final result = await usecase.call('2024-12-01', '2024-12-31');

      // Assert - White Box: Validasi empty result
      expect(result, isEmpty);
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenThrow(Exception('Invalid date range'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('2024-01-31', '2024-01-01'), // Invalid range
        throwsException,
      );
    });
  });

  // ========================================
  // 7. GetTotalRevenue Use Case
  // ========================================
  group('GetTotalRevenue UseCase - White Box Testing', () {
    late GetTotalRevenue usecase;

    setUp(() {
      usecase = GetTotalRevenue(mockRepository);
    });

    test('harus call repository dengan params yang benar', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 1500000);

      when(() => mockRepository.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi method call
      verify(() => mockRepository.getTotalRevenue('2024-01-01', '2024-01-31'))
          .called(1);
    });

    test('harus return total revenue dari repository', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 2500000);

      when(() => mockRepository.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi data flow
      expect(result, equals(mockResult));
      expect(result.totalRevenue, equals(2500000));
    });

    test('harus support null parameters untuk all-time total', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 10000000);

      when(() => mockRepository.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act - Get total revenue all time
      final result = await usecase.call(null, null);

      // Assert - White Box: Validasi nullable params
      verify(() => mockRepository.getTotalRevenue(null, null)).called(1);
      expect(result.totalRevenue, equals(10000000));
    });

    test('harus return 0 jika tidak ada revenue di range tersebut', () async {
      // Arrange
      final mockResult = ReportEntity(totalRevenue: 0);

      when(() => mockRepository.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockResult);

      // Act
      final result = await usecase.call('2025-01-01', '2025-01-31');

      // Assert - White Box: Validasi zero revenue
      expect(result.totalRevenue, equals(0));
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getTotalRevenue(any(), any()))
          .thenThrow(Exception('Calculation error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call('2024-01-01', '2024-01-31'),
        throwsException,
      );
    });
  });
}