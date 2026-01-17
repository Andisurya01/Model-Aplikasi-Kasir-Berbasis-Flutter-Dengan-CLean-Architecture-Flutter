import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/report/domain/entities/reports.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_non_cash_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_top_products_by_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_best_seller_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/products/get_slow_moving_products.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_summary_revenue.dart';
import 'package:project_skripsi/features/report/domain/usecase/revenue/get_total_revenue.dart';
import 'package:project_skripsi/features/report/presentation/controllers/report_controller.dart';

// Mock Use Cases
class MockGetCashRevenue extends Mock implements GetCashRevenue {}

class MockGetNonCashRevenue extends Mock implements GetNonCashRevenue {}

class MockGetTopProductsByRevenue extends Mock
    implements GetTopProductsByRevenue {}

class MockGetBestSellerProducts extends Mock implements GetBestSellerProducts {}

class MockGetSlowMovingProducts extends Mock implements GetSlowMovingProducts {}

class MockGetSummaryRevenue extends Mock implements GetSummaryRevenue {}

class MockGetTotalRevenue extends Mock implements GetTotalRevenue {}

void main() {
  late ReportController controller;
  late MockGetCashRevenue mockGetCashRevenue;
  late MockGetNonCashRevenue mockGetNonCashRevenue;
  late MockGetTopProductsByRevenue mockGetTopProductsByRevenue;
  late MockGetBestSellerProducts mockGetBestSellerProducts;
  late MockGetSlowMovingProducts mockGetSlowMovingProducts;
  late MockGetSummaryRevenue mockGetSummaryRevenue;
  late MockGetTotalRevenue mockGetTotalRevenue;
  setUpAll(() {
    // ✅ Initialize binding untuk prevent WidgetsBinding error
    TestWidgetsFlutterBinding.ensureInitialized();
  });
  setUp(() {
    // ✅ Enable test mode untuk skip dialog
    Get.testMode = true;
    mockGetCashRevenue = MockGetCashRevenue();
    mockGetNonCashRevenue = MockGetNonCashRevenue();
    mockGetTopProductsByRevenue = MockGetTopProductsByRevenue();
    mockGetBestSellerProducts = MockGetBestSellerProducts();
    mockGetSlowMovingProducts = MockGetSlowMovingProducts();
    mockGetSummaryRevenue = MockGetSummaryRevenue();
    mockGetTotalRevenue = MockGetTotalRevenue();

    // Mock all initial fetch calls untuk prevent API call di onInit
    when(
      () => mockGetCashRevenue.call(any(), any()),
    ).thenAnswer((_) async => ReportEntity(totalRevenue: 0));
    when(
      () => mockGetNonCashRevenue.call(any(), any()),
    ).thenAnswer((_) async => ReportEntity(totalRevenue: 0));
    when(
      () => mockGetTopProductsByRevenue.call(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        take: any(named: 'take'),
        skip: any(named: 'skip'),
      ),
    ).thenAnswer((_) async => []);
    when(
      () => mockGetBestSellerProducts.call(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        take: any(named: 'take'),
      ),
    ).thenAnswer((_) async => []);
    when(
      () => mockGetSlowMovingProducts.call(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        take: any(named: 'take'),
      ),
    ).thenAnswer((_) async => []);
    when(
      () => mockGetSummaryRevenue.call(any(), any()),
    ).thenAnswer((_) async => []);
    when(
      () => mockGetTotalRevenue.call(any(), any()),
    ).thenAnswer((_) async => ReportEntity(totalRevenue: 0));

    controller = ReportController(
      mockGetCashRevenue,
      mockGetNonCashRevenue,
      mockGetTopProductsByRevenue,
      mockGetBestSellerProducts,
      mockGetSlowMovingProducts,
      mockGetSummaryRevenue,
      mockGetTotalRevenue,
    );
  });

  tearDown(() {
    Get.reset();
  });

  group('ReportController - fetchCashRevenue - White Box Testing', () {
    test('harus set isLoading true saat mulai fetch', () async {
      // Arrange
      when(
        () => mockGetCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 500000));

      // Act
      final future = controller.fetchCashRevenue();

      // Assert - White Box: Validasi state management (loading start)
      expect(controller.isLoading.value, true);

      await future;
    });

    test(
      'harus call getCashRevenue use case dengan params yang benar',
      () async {
        // Arrange
        when(
          () => mockGetCashRevenue.call(any(), any()),
        ).thenAnswer((_) async => ReportEntity(totalRevenue: 500000));

        // Act
        await controller.fetchCashRevenue();

        // Assert - White Box: Validasi use case call dengan params
        verify(
          () => mockGetCashRevenue.call(
            controller.startDate.value,
            any(), // formatted date
          ),
        ).called(1);
      },
    );

    test(
      'harus update cashRevenue dengan totalRevenue dari use case',
      () async {
        // Arrange
        when(
          () => mockGetCashRevenue.call(any(), any()),
        ).thenAnswer((_) async => ReportEntity(totalRevenue: 750000));

        // Act
        await controller.fetchCashRevenue();

        // Assert - White Box: Validasi state update
        expect(controller.cashRevenue.value, equals(750000));
      },
    );

    test('harus set cashRevenue ke 0 jika totalRevenue null', () async {
      // Arrange
      when(
        () => mockGetCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: null));

      // Act
      await controller.fetchCashRevenue();

      // Assert - White Box: Validasi null handling dengan ?? operator
      expect(controller.cashRevenue.value, equals(0));
    });

    test('harus set isLoading false setelah selesai', () async {
      // Arrange
      when(
        () => mockGetCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 500000));

      // Act
      await controller.fetchCashRevenue();

      // Assert - White Box: Validasi cleanup di finally
      expect(controller.isLoading.value, false);
    });

    test('harus handle ApiFailure dan set errorMessage', () async {
      // Arrange
      when(
        () => mockGetCashRevenue.call(any(), any()),
      ).thenThrow(ApiFailure('Network error', statusCode: 503));

      // Act
      await controller.fetchCashRevenue();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch cash revenue'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchNonCashRevenue - White Box Testing', () {
    test('harus set isLoading true saat mulai fetch', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 300000));

      // Act
      final future = controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi state management
      expect(controller.isLoading.value, true);

      await future;
    });

    test('harus call getNonCashRevenue use case', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 300000));

      // Act
      await controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi use case call
      verify(() => mockGetNonCashRevenue.call(any(), any())).called(1);
    });

    test('harus update nonCashRevenue dengan data dari use case', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 450000));

      // Act
      await controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi state update
      expect(controller.nonCashRevenue.value, equals(450000));
    });

    test('harus set nonCashRevenue ke 0 jika totalRevenue null', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: null));

      // Act
      await controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi null coalescing
      expect(controller.nonCashRevenue.value, equals(0));
    });

    test('harus set isLoading false di finally', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 300000));

      // Act
      await controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi cleanup
      expect(controller.isLoading.value, false);
    });

    test('harus handle ApiFailure dengan benar', () async {
      // Arrange
      when(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).thenThrow(ApiFailure('Database error', statusCode: 500));

      // Act
      await controller.fetchNonCashRevenue();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch cash revenue'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchTopProductsByRevenue - White Box Testing', () {
    test('harus call use case dengan pagination params', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Kopi', totalRevenue: 300000),
      ];

      when(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          skip: any(named: 'skip'),
        ),
      ).thenAnswer((_) async => mockProducts);

      controller.currentPage.value = 2;
      controller.itemsPerPage.value = 10;

      // Act
      await controller.fetchTopProductsByRevenue();

      // Assert - White Box: Validasi pagination calculation
      verify(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: 10,
          skip: 10, // (2-1) * 10
        ),
      ).called(1);
    });

    test('harus update topProducts list dengan data dari use case', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Kopi', totalRevenue: 300000),
        ReportEntity(productName: 'Teh', totalRevenue: 200000),
      ];

      when(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          skip: any(named: 'skip'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchTopProductsByRevenue();

      // Assert - White Box: Validasi state update
      expect(controller.topProducts.length, equals(2));
      expect(controller.topProducts[0].productName, equals('Kopi'));
    });

    test('harus handle ApiFailure dan set errorMessage', () async {
      // Arrange
      when(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          skip: any(named: 'skip'),
        ),
      ).thenThrow(ApiFailure('Invalid params', statusCode: 400));

      // Act
      await controller.fetchTopProductsByRevenue();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch top products'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchBestSellerProducts - White Box Testing', () {
    test('harus call use case dengan take = 10', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Kopi', totalQuantity: 100),
      ];

      when(
        () => mockGetBestSellerProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchBestSellerProducts();

      // Assert - White Box: Validasi hardcoded take value
      verify(
        () => mockGetBestSellerProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: 10,
        ),
      ).called(1);
    });

    test('harus update bestSellerProducts list', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Kopi', totalQuantity: 100),
        ReportEntity(productName: 'Teh', totalQuantity: 80),
      ];

      when(
        () => mockGetBestSellerProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchBestSellerProducts();

      // Assert - White Box: Validasi state update
      expect(controller.bestSellerProducts.length, equals(2));
      expect(controller.bestSellerProducts[0].totalQuantity, equals(100));
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      when(
        () => mockGetBestSellerProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenThrow(ApiFailure('Query error', statusCode: 500));

      // Act
      await controller.fetchBestSellerProducts();

      // Assert - White Box: Validasi error handling
      expect(controller.errorMessage.value, isNotEmpty);
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchSlowMovingProducts - White Box Testing', () {
    test('harus call use case tanpa take parameter', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Produk A', totalQuantity: 2),
      ];

      when(
        () => mockGetSlowMovingProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchSlowMovingProducts();

      // Assert - White Box: Validasi no take param (nullable)
      verify(
        () => mockGetSlowMovingProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: null, // Tidak ada take
        ),
      ).called(1);
    });

    test('harus update slowMovingProducts list', () async {
      // Arrange
      final mockProducts = [
        ReportEntity(productName: 'Produk A', totalQuantity: 2),
        ReportEntity(productName: 'Produk B', totalQuantity: 1),
      ];

      when(
        () => mockGetSlowMovingProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchSlowMovingProducts();

      // Assert - White Box: Validasi state update
      expect(controller.slowMovingProducts.length, equals(2));
      expect(controller.slowMovingProducts[0].totalQuantity, equals(2));
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      when(
        () => mockGetSlowMovingProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).thenThrow(ApiFailure('Connection timeout', statusCode: 504));

      // Act
      await controller.fetchSlowMovingProducts();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch top products'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchSummaryRevenue - White Box Testing', () {
    test('harus call use case dengan date range', () async {
      // Arrange
      final mockSummary = [
        ReportEntity(date: DateTime.parse('2024-01-01'), totalRevenue: 100000),
      ];

      when(
        () => mockGetSummaryRevenue.call(any(), any()),
      ).thenAnswer((_) async => mockSummary);

      // Act
      await controller.fetchSummaryRevenue();

      // Assert - White Box: Validasi use case call
      verify(() => mockGetSummaryRevenue.call(any(), any())).called(1);
    });

    test('harus update summaryRevenue list', () async {
      // Arrange
      final mockSummary = [
        ReportEntity(date: DateTime.parse('2024-01-01'), totalRevenue: 100000),
        ReportEntity(date: DateTime.parse('2024-01-02'), totalRevenue: 150000),
      ];

      when(
        () => mockGetSummaryRevenue.call(any(), any()),
      ).thenAnswer((_) async => mockSummary);

      // Act
      await controller.fetchSummaryRevenue();

      // Assert - White Box: Validasi state update
      expect(controller.summaryRevenue.length, equals(2));
      expect(controller.summaryRevenue[0].totalRevenue, equals(100000));
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      when(
        () => mockGetSummaryRevenue.call(any(), any()),
      ).thenThrow(ApiFailure('Invalid date range', statusCode: 400));

      // Act
      await controller.fetchSummaryRevenue();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch summary revenue'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - fetchTotalRevenue - White Box Testing', () {
    test('harus call use case dengan date params', () async {
      // Arrange
      when(
        () => mockGetTotalRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 1000000));

      // Act
      await controller.fetchTotalRevenue();

      // Assert - White Box: Validasi use case call
      verify(() => mockGetTotalRevenue.call(any(), any())).called(1);
    });

    test('harus update totalRevenue dengan data dari use case', () async {
      // Arrange
      when(
        () => mockGetTotalRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: 2500000));

      // Act
      await controller.fetchTotalRevenue();

      // Assert - White Box: Validasi state update
      expect(controller.totalRevenue.value, equals(2500000));
    });

    test('harus set totalRevenue ke 0 jika null', () async {
      // Arrange
      when(
        () => mockGetTotalRevenue.call(any(), any()),
      ).thenAnswer((_) async => ReportEntity(totalRevenue: null));

      // Act
      await controller.fetchTotalRevenue();

      // Assert - White Box: Validasi null coalescing
      expect(controller.totalRevenue.value, equals(0));
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      when(
        () => mockGetTotalRevenue.call(any(), any()),
      ).thenThrow(ApiFailure('Calculation error', statusCode: 500));

      // Act
      await controller.fetchTotalRevenue();

      // Assert - White Box: Validasi error handling
      expect(
        controller.errorMessage.value,
        contains('Failed to fetch total revenue'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('ReportController - Pagination - White Box Testing', () {
    test('totalPages harus dihitung dengan benar', () {
      // Arrange - Add 12 products, itemsPerPage = 5
      for (int i = 0; i < 12; i++) {
        controller.topProducts.add(
          ReportEntity(productName: 'Product $i', totalRevenue: 1000),
        );
      }

      // Act
      final totalPages = controller.totalPages;

      // Assert - White Box: Validasi calculation (12 / 5) + 1 = 3
      expect(totalPages, equals(3));
    });

    test('hasNextPage harus return true jika currentPage < totalPages', () {
      // Arrange
      controller.currentPage.value = 1;
      for (int i = 0; i < 10; i++) {
        controller.topProducts.add(ReportEntity(productName: 'Product $i'));
      }

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasNextPage, true);
    });

    test('hasNextPage harus return false jika currentPage >= totalPages', () {
      // Arrange
      controller.currentPage.value = 2;
      for (int i = 0; i < 5; i++) {
        controller.topProducts.add(ReportEntity(productName: 'Product $i'));
      }

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasNextPage, false);
    });

    test('hasPrevPage harus return true jika currentPage > 1', () {
      // Arrange
      controller.currentPage.value = 2;

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasPrevPage, true);
    });

    test('hasPrevPage harus return false jika currentPage == 1', () {
      // Arrange
      controller.currentPage.value = 1;

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasPrevPage, false);
    });

    test(
      'nextPage harus increment currentPage dan call fetchTopProductsByRevenue',
      () async {
        // Arrange
        for (int i = 0; i < 10; i++) {
          controller.topProducts.add(ReportEntity(productName: 'Product $i'));
        }

        when(
          () => mockGetTopProductsByRevenue.call(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          ),
        ).thenAnswer((_) async => []);

        controller.currentPage.value = 1;

        // Act
        controller.nextPage();

        // Assert - White Box: Validasi increment logic
        expect(controller.currentPage.value, equals(2));
        verify(
          () => mockGetTopProductsByRevenue.call(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          ),
        ).called(greaterThan(0));
      },
    );

    test('nextPage tidak melakukan apa-apa jika hasNextPage false', () {
      // Arrange
      controller.currentPage.value = 2;
      controller.topProducts.add(ReportEntity(productName: 'Product 1'));

      // Act
      controller.nextPage();

      // Assert - White Box: Validasi conditional branch
      expect(controller.currentPage.value, equals(2)); // Tidak berubah
    });

    test('prevPage harus decrement currentPage', () async {
      // Arrange
      when(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          skip: any(named: 'skip'),
        ),
      ).thenAnswer((_) async => []);

      controller.currentPage.value = 3;

      // Act
      controller.prevPage();

      // Assert - White Box: Validasi decrement logic
      expect(controller.currentPage.value, equals(2));
    });

    test('prevPage tidak melakukan apa-apa jika hasPrevPage false', () {
      // Arrange
      controller.currentPage.value = 1;

      // Act
      controller.prevPage();

      // Assert - White Box: Validasi conditional branch
      expect(controller.currentPage.value, equals(1)); // Tidak berubah
    });
  });

  group('ReportController - onInit Lifecycle - White Box Testing', () {
    test('harus call semua fetch methods saat onInit', () {
      // Assert - White Box: Validasi initialization
      // Semua fetch method dipanggil di onInit
      verify(
        () => mockGetCashRevenue.call(any(), any()),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetNonCashRevenue.call(any(), any()),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetTopProductsByRevenue.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          skip: any(named: 'skip'),
        ),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetBestSellerProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetSlowMovingProducts.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
        ),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetSummaryRevenue.call(any(), any()),
      ).called(greaterThanOrEqualTo(1));
      verify(
        () => mockGetTotalRevenue.call(any(), any()),
      ).called(greaterThanOrEqualTo(1));
    });
  });

  group('ReportController - Utility Methods - White Box Testing', () {
    test('printSwitch harus print length dari kedua list', () {
      // Arrange
      controller.bestSellerProducts.add(ReportEntity(productName: 'Kopi'));
      controller.slowMovingProducts.addAll([
        ReportEntity(productName: 'A'),
        ReportEntity(productName: 'B'),
      ]);

      // Act - method ini cuma print, tidak ada assertion
      controller.printSwitch();

      // Assert - White Box: Validasi method execution (tidak crash)
      expect(controller.bestSellerProducts.length, equals(1));
      expect(controller.slowMovingProducts.length, equals(2));
    });
  });
}
