import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/report/data/datasources/report_api.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late ReportApi reportApi;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    reportApi = ReportApi(mockDio);
  });

  group('ReportApi - productSummary', () {
    test('harus call GET /reports/product-summary', () async {
      // Arrange
      final responseData = {
        'total_revenue': 1000000,
        'total_transactions': 50,
        'total_qty_sold': 100,
      };

      when(() => mockDio.get(any())).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/product-summary'),
          ));

      // Act
      await reportApi.productSummary();

      // Assert - White Box: Validasi endpoint
      verify(() => mockDio.get('/reports/product-summary')).called(1);
    });

    test('harus parse response menjadi ReportModel', () async {
      // Arrange
      final responseData = {
        'total_revenue': 1000000,
        'total_transactions': 50,
        'total_qty_sold': 100,
      };

      when(() => mockDio.get(any())).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/product-summary'),
          ));

      // Act
      final result = await reportApi.productSummary();

      // Assert - White Box: Validasi parsing
      expect(result.totalRevenue, equals(1000000));
      expect(result.totalTransactions, equals(50));
      expect(result.totalQuantity, equals(100));
    });

    test('harus throw ApiFailure dengan message dari response saat DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/reports/product-summary'),
        response: Response(
          data: {'message': 'Data tidak ditemukan'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/reports/product-summary'),
        ),
      );

      when(() => mockDio.get(any())).thenThrow(dioError);

      // Act & Assert - White Box: Validasi error handling
      expect(
        () => reportApi.productSummary(),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Data tidak ditemukan' &&
              e.statusCode == 404),
        ),
      );
    });

    test('harus throw ApiFailure generic saat general exception', () async {
      // Arrange
      when(() => mockDio.get(any())).thenThrow(Exception('Unknown error'));

      // Act & Assert - White Box: Validasi error handling path 2
      expect(
        () => reportApi.productSummary(),
        throwsA(
          predicate((e) =>
              e is ApiFailure && e.message == 'Gagal terhubung ke server'),
        ),
      );
    });
  });

  group('ReportApi - getCashRevenue', () {
    test('harus call GET /reports/revenue/cash dengan query params', () async {
      // Arrange
      final responseData = {
        'total_revenue': 500000,
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/revenue/cash'),
          ));

      // Act
      await reportApi.getCashRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi endpoint dan params
      final captured = verify(() => mockDio.get(
            '/reports/revenue/cash',
            queryParameters: captureAny(named: 'queryParameters'),
          )).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams['startDate'], equals('2024-01-01'));
      expect(queryParams['endDate'], equals('2024-01-31'));
    });

    test('harus skip query params jika null', () async {
      // Arrange
      final responseData = {'total_revenue': 500000};

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/revenue/cash'),
          ));

      // Act
      await reportApi.getCashRevenue(null, null);

      // Assert - White Box: Validasi conditional query params
      final captured = verify(() => mockDio.get(
            any(),
            queryParameters: captureAny(named: 'queryParameters'),
          )).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams.containsKey('startDate'), isFalse);
      expect(queryParams.containsKey('endDate'), isFalse);
    });

    test('harus return raw response data', () async {
      // Arrange
      final responseData = {
        'total_revenue': 500000,
        'total_transactions': 25,
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/revenue/cash'),
          ));

      // Act
      final result = await reportApi.getCashRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi return value
      expect(result, equals(responseData));
      expect(result['total_revenue'], equals(500000));
    });
  });

  group('ReportApi - getTopProductsByRevenue', () {
    test('harus call GET /reports/top-products-by-revenue dengan semua params', () async {
      // Arrange
      final responseData = {
        'products': [
          {
            'product_name': 'Kopi',
            'total_revenue': 300000,
            'total_qty_sold': 20,
          }
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/top-products-by-revenue'),
          ));

      // Act
      await reportApi.getTopProductsByRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 10,
        skip: 0,
      );

      // Assert - White Box: Validasi semua query params
      final captured = verify(() => mockDio.get(
            '/reports/top-products-by-revenue',
            queryParameters: captureAny(named: 'queryParameters'),
          )).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams['startDate'], equals('2024-01-01'));
      expect(queryParams['endDate'], equals('2024-01-31'));
      expect(queryParams['limit'], equals(10));
      expect(queryParams['skip'], equals(0));
    });

    test('harus return list dari response.data["products"]', () async {
      // Arrange
      final responseData = {
        'products': [
          {
            'product_name': 'Kopi',
            'total_revenue': 300000,
            'total_qty_sold': 20,
          },
          {
            'product_name': 'Teh',
            'total_revenue': 200000,
            'total_qty_sold': 15,
          }
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/top-products-by-revenue'),
          ));

      // Act
      final result = await reportApi.getTopProductsByRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data extraction
      expect(result, isA<List>());
      expect(result.length, equals(2));
      expect(result, equals(responseData['products']));
    });

    test('harus throw ApiFailure saat status code bukan 200', () async {
      // Arrange
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: {'error': 'Bad Request'},
            statusCode: 400,
            requestOptions: RequestOptions(path: '/reports/top-products-by-revenue'),
          ));

      // Act & Assert - White Box: Validasi conditional branch
      expect(
        () => reportApi.getTopProductsByRevenue(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsException,
      );
    });

    test('harus throw ApiFailure dengan message dari DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/reports/top-products-by-revenue'),
        response: Response(
          data: {'message': 'Unauthorized'},
          statusCode: 401,
          requestOptions: RequestOptions(path: '/reports/top-products-by-revenue'),
        ),
      );

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(dioError);

      // Act & Assert
      expect(
        () => reportApi.getTopProductsByRevenue(
          startDate: '2024-01-01',
          endDate: '2024-01-31',
        ),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Unauthorized' &&
              e.statusCode == 401),
        ),
      );
    });
  });

  group('ReportApi - getSlowMovingProducts', () {
    test('harus call GET /reports/slow-moving dengan params yang benar', () async {
      // Arrange
      final responseData = {
        'slow_moving': [
          {
            'product_name': 'Produk A',
            'total_qty_sold': 2,
          }
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/slow-moving'),
          ));

      // Act
      await reportApi.getSlowMovingProducts(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 5,
      );

      // Assert - White Box: Validasi endpoint dan params
      final captured = verify(() => mockDio.get(
            '/reports/slow-moving',
            queryParameters: captureAny(named: 'queryParameters'),
          )).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams['startDate'], equals('2024-01-01'));
      expect(queryParams['endDate'], equals('2024-01-31'));
      expect(queryParams['limit'], equals(5));
    });

    test('harus return list dari response.data["slow_moving"]', () async {
      // Arrange
      final responseData = {
        'slow_moving': [
          {'product_name': 'Produk A', 'total_qty_sold': 2},
          {'product_name': 'Produk B', 'total_qty_sold': 1},
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/slow-moving'),
          ));

      // Act
      final result = await reportApi.getSlowMovingProducts(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data extraction
      expect(result, isA<List>());
      expect(result.length, equals(2));
    });
  });

  group('ReportApi - getSummaryRevenue', () {
    test('harus call GET /reports/summary dengan required params', () async {
      // Arrange
      final responseData = {
        'summary': [
          {
            'date': '2024-01-01',
            'total_revenue': 100000,
            'total_transactions': 5,
            'total_qty_sold': 10,
          }
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/summary'),
          ));

      // Act
      await reportApi.getSummaryRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi params
      final captured = verify(() => mockDio.get(
            '/reports/summary',
            queryParameters: captureAny(named: 'queryParameters'),
          )).captured;

      final queryParams = captured.first as Map<String, dynamic>;
      expect(queryParams['startDate'], equals('2024-01-01'));
      expect(queryParams['endDate'], equals('2024-01-31'));
    });

    test('harus return list dari response.data["summary"]', () async {
      // Arrange
      final responseData = {
        'summary': [
          {'date': '2024-01-01', 'total_revenue': 100000},
          {'date': '2024-01-02', 'total_revenue': 150000},
        ]
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/summary'),
          ));

      // Act
      final result = await reportApi.getSummaryRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi data extraction
      expect(result, isA<List>());
      expect(result.length, equals(2));
    });
  });

  group('ReportApi - getTotalRevenue', () {
    test('harus call GET /reports/revenue dengan query params', () async {
      // Arrange
      final responseData = {
        '_sum': {'total': 1000000}
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/revenue'),
          ));

      // Act
      await reportApi.getTotalRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi endpoint
      verify(() => mockDio.get(
            '/reports/revenue',
            queryParameters: any(named: 'queryParameters'),
          )).called(1);
    });

    test('harus return raw response data', () async {
      // Arrange
      final responseData = {
        '_sum': {'total': 1000000}
      };

      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/reports/revenue'),
          ));

      // Act
      final result = await reportApi.getTotalRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi return value
      expect(result, equals(responseData));
    });
  });
}
