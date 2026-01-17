import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/product.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_top_product_usecase.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_revenue_today_usecase.dart';
import 'package:project_skripsi/features/dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class MockGetTopProductUsecase extends Mock implements GetTopProductUsecase {}

class MockGetRevenueTodayUsecase extends Mock
    implements GetRevenueTodayUsecase {}

class MockSocketService extends Mock implements SocketService {}

class MockSocket extends Mock implements IO.Socket {}

void main() {
  late DashboardController controller;
  late MockGetTopProductUsecase mockGetTopProductUsecase;
  late MockGetRevenueTodayUsecase mockGetRevenueTodayUsecase;
  late MockSocketService mockSocketService;
  late MockSocket mockSocket;

  setUp(() {
    mockGetTopProductUsecase = MockGetTopProductUsecase();
    mockGetRevenueTodayUsecase = MockGetRevenueTodayUsecase();
    mockSocketService = MockSocketService();
    mockSocket = MockSocket();

    // Mock socket
    when(() => mockSocketService.socket).thenReturn(mockSocket);
    when(() => mockSocket.on(any(), any())).thenReturn(() {});

    // Register socket service
    Get.put<SocketService>(mockSocketService);

    // Mock initial data fetch
    when(
      () => mockGetTopProductUsecase.call(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        take: any(named: 'take'),
        orderBy: any(named: 'orderBy'),
      ),
    ).thenAnswer((_) async => []);

    when(
      () => mockGetRevenueTodayUsecase.call(),
    ).thenAnswer((_) async => DashboardRevenue(total: 0));

    controller = DashboardController(
      mockGetTopProductUsecase,
      mockGetRevenueTodayUsecase,
    );
  });

  tearDown(() {
    Get.reset();
  });

  group('DashboardController - fetchTopProducts - White Box Testing', () {
    test('harus call getTopProductUsecase dengan params yang benar', () async {
      // Arrange
      final mockProducts = [Product(id: 'prod-1', name: 'Kopi', quantity: 20)];

      when(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchTopProducts();

      // Assert - White Box: Validasi use case call dengan params
      verify(
        () => mockGetTopProductUsecase.call(
          startDate: '2023-01-01',
          endDate: '2100-12-31',
          take: 10,
          orderBy: 'desc',
        ),
      ).called(1);
    });

    test('harus update topProducts dengan data dari use case', () async {
      // Arrange
      final mockProducts = [
        Product(id: 'prod-1', name: 'Kopi', quantity: 20),
        Product(id: 'prod-2', name: 'Teh', quantity: 20),
      ];

      when(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchTopProducts();

      // Assert - White Box: Validasi state update
      expect(controller.topProducts.length, equals(2));
      expect(controller.topProducts[0].name, equals('Kopi'));
      expect(controller.topProducts[1].name, equals('Teh'));
    });

    test('harus set isLoading false di finally block', () async {
      // Arrange
      final mockProducts = [Product(id: 'prod-1', name: 'Kopi', quantity: 10)];

      when(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenAnswer((_) async => mockProducts);

      // Act
      await controller.fetchTopProducts();

      // Assert - White Box: Validasi loading cleanup
      expect(controller.isLoading.value, false);
    });

    test('harus set isLoading false meskipun terjadi ApiFailure', () async {
      // Arrange
      when(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenThrow(ApiFailure('Server error', statusCode: 500));

      // Act
      await controller.fetchTopProducts();

      // Assert - White Box: Validasi cleanup di error case
      expect(controller.isLoading.value, false);
    });

    test('harus handle ApiFailure dengan benar', () async {
      // Arrange
      when(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).thenThrow(ApiFailure('Network error', statusCode: 503));

      // Act
      await controller.fetchTopProducts();

      // Assert - White Box: Validasi error handling (tidak crash)
      expect(controller.isLoading.value, false);
      // Dialog akan di-show tapi kita tidak test UI di unit test
    });
  });

  group('DashboardController - fetchRevenueToday - White Box Testing', () {
    test('harus call getRevenueTodayUsecase', () async {
      // Arrange
      final mockRevenue = DashboardRevenue(total: 500000);

      when(
        () => mockGetRevenueTodayUsecase.call(),
      ).thenAnswer((_) async => mockRevenue);

      // Act
      controller.fetchRevenueToday();

      // Assert - White Box: Validasi use case call
      verify(() => mockGetRevenueTodayUsecase.call()).called(1);
    });

    test('harus update revenueToday dengan data dari use case', () async {
      // Arrange
      final mockRevenue = DashboardRevenue(total: 750000);

      when(
        () => mockGetRevenueTodayUsecase.call(),
      ).thenAnswer((_) async => mockRevenue);

      // Act
      controller.fetchRevenueToday();

      // Assert - White Box: Validasi state update
      expect(controller.revenueToday.value, equals(750000));
    });

    test('harus extract total dari DashboardRevenue entity', () async {
      // Arrange
      final mockRevenue = DashboardRevenue(total: 1000000);

      when(
        () => mockGetRevenueTodayUsecase.call(),
      ).thenAnswer((_) async => mockRevenue);

      // Act
      controller.fetchRevenueToday();

      // Assert - White Box: Validasi data extraction
      expect(controller.revenueToday.value, equals(1000000));
      // transactions tidak disimpan, hanya total
    });

    test('harus handle exception tanpa crash', () async {
      // Arrange
      when(
        () => mockGetRevenueTodayUsecase.call(),
      ).thenThrow(Exception('Database timeout'));

      // Act
      controller.fetchRevenueToday();

      // Assert - White Box: Validasi error handling (tidak crash)
      // Error di-print tapi tidak throw
      expect(controller.revenueToday.value, equals(0)); // Tetap default value
    });
  });

  // group('DashboardController - Socket Listeners - White Box Testing', () {
  //   test(
  //     'harus register socket listener untuk "transaction midtrans created"',
  //     () {
  //       // Assert - White Box: Validasi socket listener registration
  //       verify(
  //         () => mockSocket.on('transaction midtrans created', any()),
  //       ).called(1);
  //     },
  //   );

  //   test(
  //     'socket listener harus trigger fetchTopProducts dan fetchRevenueToday',
  //     () async {
  //       // Arrange
  //       Function? socketCallback;
  //       when(
  //         () => mockSocket.on('transaction midtrans created', any()),
  //       ).thenAnswer((invocation) {
  //         socketCallback = invocation.positionalArguments[1] as Function;
  //       });

  //       when(
  //         () => mockGetTopProductUsecase.call(
  //           startDate: any(named: 'startDate'),
  //           endDate: any(named: 'endDate'),
  //           take: any(named: 'take'),
  //           orderBy: any(named: 'orderBy'),
  //         ),
  //       ).thenAnswer((_) async => []);

  //       when(
  //         () => mockGetRevenueTodayUsecase.call(),
  //       ).thenAnswer((_) async => DashboardRevenue(total: 0));

  //       // Re-create controller to capture callback
  //       controller = DashboardController(
  //         mockGetTopProductUsecase,
  //         mockGetRevenueTodayUsecase,
  //       );

  //       // Act - Trigger socket event
  //       if (socketCallback != null) {
  //         socketCallback!({'transactionId': 'trx-123'});
  //         await Future.delayed(Duration(milliseconds: 100));
  //       }

  //       // Assert - White Box: Validasi callback behavior
  //       // Callback should trigger both fetch methods
  //       verify(
  //         () => mockGetTopProductUsecase.call(
  //           startDate: any(named: 'startDate'),
  //           endDate: any(named: 'endDate'),
  //           take: any(named: 'take'),
  //           orderBy: any(named: 'orderBy'),
  //         ),
  //       ).called(greaterThanOrEqualTo(1));

  //       verify(
  //         () => mockGetRevenueTodayUsecase.call(),
  //       ).called(greaterThanOrEqualTo(1));
  //     },
  //   );
  // });

  group('DashboardController - onInit Lifecycle - White Box Testing', () {
    test('harus call fetchTopProducts saat onInit', () {
      // Assert - White Box: Validasi initialization
      // fetchTopProducts dipanggil di onInit
      verify(
        () => mockGetTopProductUsecase.call(
          startDate: any(named: 'startDate'),
          endDate: any(named: 'endDate'),
          take: any(named: 'take'),
          orderBy: any(named: 'orderBy'),
        ),
      ).called(greaterThanOrEqualTo(1));
    });

    test('harus call fetchRevenueToday saat onInit', () {
      // Assert - White Box: Validasi initialization
      // fetchRevenueToday dipanggil di onInit
      verify(
        () => mockGetRevenueTodayUsecase.call(),
      ).called(greaterThanOrEqualTo(1));
    });

    test('harus setup socket listeners saat onInit', () {
      // Assert - White Box: Validasi socket setup
      verify(
        () => mockSocket.on('transaction midtrans created', any()),
      ).called(1);
    });
  });
}
