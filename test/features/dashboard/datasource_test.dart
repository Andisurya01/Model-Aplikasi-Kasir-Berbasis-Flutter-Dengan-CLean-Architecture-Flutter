import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/dashboard/data/datasources/dashboard_api.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late DashboardApiDashboard dashboardApi;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    dashboardApi = DashboardApiDashboard(mockDio);
  });

  group('DashboardApi - getTopProducts - White Box Testing', () {
    test(
      'harus call GET /reports/top-products dengan semua query params',
      () async {
        // Arrange
        final responseData = [
          {
            'id': 'prod-1',
            'name': 'Kopi',
            'totalRevenue': 300000,
            'totalSold': 20,
          },
        ];

        when(
          () => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/top-products'),
          ),
        );

        // Act
        await dashboardApi.getTopProducts(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
          take: 10,
          orderBy: 'desc',
        );

        // Assert - White Box: Validasi endpoint dan params
        final captured =
            verify(
              () => mockDio.get(
                '/reports/top-products',
                queryParameters: captureAny(named: 'queryParameters'),
              ),
            ).captured;

        final queryParams = captured.first as Map<String, dynamic>;
        expect(queryParams['startDate'], equals('2024-01-01'));
        expect(queryParams['endDate'], equals('2024-01-31'));
        expect(queryParams['limit'], equals(10));
        expect(queryParams['order'], equals('desc'));
      },
    );

    test('harus support optional params (take dan orderBy nullable)', () async {
      // Arrange
      final responseData = [
        {'id': 'prod-1', 'name': 'Kopi'},
      ];

      when(
        () =>
            mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/reports/top-products'),
        ),
      );

      // Act - tanpa take dan orderBy
      await dashboardApi.getTopProducts(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi optional params
      final captured =
          verify(
            () => mockDio.get(
              any(),
              queryParameters: captureAny(named: 'queryParameters'),
            ),
          ).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams['limit'], isNull);
      expect(queryParams['order'], isNull);
    });

    test('harus return list dari response.data saat status 200', () async {
      // Arrange
      final responseData = [
        {'id': 'prod-1', 'name': 'Kopi', 'totalRevenue': 300000},
        {'id': 'prod-2', 'name': 'Teh', 'totalRevenue': 200000},
      ];

      when(
        () =>
            mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/reports/top-products'),
        ),
      );

      // Act
      final result = await dashboardApi.getTopProducts(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data return
      expect(result, isA<List>());
      expect(result.length, equals(2));
      expect(result, equals(responseData));
    });

    test('harus throw Exception saat status code bukan 200', () async {
      // Arrange
      when(
        () =>
            mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer(
        (_) async => Response(
          data: {'error': 'Not Found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/reports/top-products'),
        ),
      );

      // Act & Assert - White Box: Validasi conditional branch
      expect(
        () => dashboardApi.getTopProducts(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsException,
      );
    });

    test(
      'harus throw ApiFailure dengan message dari response saat DioException',
      () async {
        // Arrange
        final dioError = DioException(
          requestOptions: RequestOptions(path: '/reports/top-products'),
          response: Response(
            data: {'message': 'Invalid date range'},
            statusCode: 400,
            requestOptions: RequestOptions(path: '/reports/top-products'),
          ),
        );

        when(
          () => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenThrow(dioError);

        // Act & Assert - White Box: Validasi error handling path 1
        expect(
          () => dashboardApi.getTopProducts(
            startDate: '2024-01-31',
            endDate: '2024-01-01',
          ),
          throwsA(
            predicate(
              (e) =>
                  e is ApiFailure &&
                  e.message == 'Invalid date range' &&
                  e.statusCode == 400,
            ),
          ),
        );
      },
    );

    test('harus throw ApiFailure generic saat general exception', () async {
      // Arrange
      when(
        () =>
            mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenThrow(Exception('Network error'));

      // Act & Assert - White Box: Validasi error handling path 2
      expect(
        () => dashboardApi.getTopProducts(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsA(
          predicate(
            (e) => e is ApiFailure && e.message == 'Gagal terhubung ke server',
          ),
        ),
      );
    });
  });

  group('DashboardApi - getRevenueToday - White Box Testing', () {
    test('harus call GET /reports/revenue/today', () async {
      // Arrange
      final responseData = {'total': 500000, 'transactions': 25};

      when(() => mockDio.get(any())).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/reports/revenue/today'),
        ),
      );

      // Act
      await dashboardApi.getRevenueToday();

      // Assert - White Box: Validasi endpoint
      verify(() => mockDio.get('/reports/revenue/today')).called(1);
    });

    test('harus return response.data saat status 200', () async {
      // Arrange
      final responseData = {
        "_sum": {"total": null},
      };

      // json['_sum']?['total']

      when(() => mockDio.get(any())).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/reports/revenue/today'),
        ),
      );

      // Act
      final result = await dashboardApi.getRevenueToday();
      print(result);
      // Assert - White Box: Validasi data return
      expect(result, equals(responseData));
      // expect(result['total'], equals(500000));
      // expect(result['transactions'], equals(25));
    });

    test('harus throw Exception saat status code bukan 200', () async {
      // Arrange
      when(() => mockDio.get(any())).thenAnswer(
        (_) async => Response(
          data: {'error': 'Internal Server Error'},
          statusCode: 500,
          requestOptions: RequestOptions(path: '/reports/revenue/today'),
        ),
      );

      // Act & Assert - White Box: Validasi conditional branch
      expect(() => dashboardApi.getRevenueToday(), throwsException);
    });

    test('harus rethrow general exception', () async {
      // Arrange
      when(() => mockDio.get(any())).thenThrow(Exception('Connection timeout'));

      // Act & Assert - White Box: Validasi rethrow general exception
      expect(() => dashboardApi.getRevenueToday(), throwsException);
    });
  });
}
