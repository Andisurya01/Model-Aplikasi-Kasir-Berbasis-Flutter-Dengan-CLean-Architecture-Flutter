import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/category/data/datasources/category_api.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late CategoryApi categoryApi;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    categoryApi = CategoryApi(mockDio);
  });

  group('CategoryApi - fetchCategories - White Box Testing', () {
    test('harus call GET /categories', () async {
      // Arrange
      final responseData = [
        {'id': '1', 'name': 'Makanan'},
        {'id': '2', 'name': 'Minuman'},
      ];

      when(() => mockDio.get(any())).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/categories'),
          ));

      // Act
      await categoryApi.fetchCategories();

      // Assert - White Box: Validasi endpoint
      verify(() => mockDio.get('/categories')).called(1);
    });

    test('harus return list dari response.data saat status 200', () async {
      // Arrange
      final responseData = [
        {'id': '1', 'name': 'Makanan'},
        {'id': '2', 'name': 'Minuman'},
      ];

      when(() => mockDio.get(any())).thenAnswer((_) async => Response(
            data: responseData,
            statusCode: 200,
            requestOptions: RequestOptions(path: '/categories'),
          ));

      // Act
      final result = await categoryApi.fetchCategories();

      // Assert - White Box: Validasi data return
      expect(result, isA<List>());
      expect(result.length, equals(2));
      expect(result, equals(responseData));
    });

    test('harus throw Exception saat status code bukan 200', () async {
      // Arrange
      when(() => mockDio.get(any())).thenAnswer((_) async => Response(
            data: {'error': 'Not Found'},
            statusCode: 404,
            requestOptions: RequestOptions(path: '/categories'),
          ));

      // Act & Assert - White Box: Validasi conditional branch
      expect(
        () => categoryApi.fetchCategories(),
        throwsException,
      );
    });

    test('harus throw ApiFailure dengan message dari response saat DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/categories'),
        response: Response(
          data: {'message': 'Unauthorized'},
          statusCode: 401,
          requestOptions: RequestOptions(path: '/categories'),
        ),
      );

      when(() => mockDio.get(any())).thenThrow(dioError);

      // Act & Assert - White Box: Validasi error handling path
      expect(
        () => categoryApi.fetchCategories(),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Unauthorized' &&
              e.statusCode == 401),
        ),
      );
    });

    test('harus throw ApiFailure generic saat general exception', () async {
      // Arrange
      when(() => mockDio.get(any())).thenThrow(Exception('Unknown error'));

      // Act & Assert - White Box: Validasi error handling fallback
      expect(
        () => categoryApi.fetchCategories(),
        throwsA(
          predicate((e) =>
              e is ApiFailure && e.message == 'Gagal terhubung ke server'),
        ),
      );
    });
  });

  group('CategoryApi - createCategory - White Box Testing', () {
    test('harus call POST /categories dengan data yang benar', () async {
      // Arrange
      final responseData = {
        'id': '3',
        'name': 'Snack',
        'description': 'category description',
      };

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/categories'),
              ));

      // Act
      await categoryApi.createCategory('Snack');

      // Assert - White Box: Validasi HTTP request
      final captured = verify(() => mockDio.post(
            '/categories',
            data: captureAny(named: 'data'),
          )).captured;

      final sentData = captured.first as Map<String, dynamic>;
      expect(sentData['name'], equals('Snack'));
      expect(sentData['description'], equals('category description'));
    });

    test('harus return response.data saat status 201', () async {
      // Arrange
      final responseData = {
        'id': '3',
        'name': 'Snack',
        'description': 'category description',
      };

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/categories'),
              ));

      // Act
      final result = await categoryApi.createCategory('Snack');

      // Assert - White Box: Validasi data return
      expect(result, equals(responseData));
      expect(result['name'], equals('Snack'));
    });

    test('harus return null saat status code bukan 201', () async {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: {'error': 'Bad Request'},
                statusCode: 400,
                requestOptions: RequestOptions(path: '/categories'),
              ));

      // Act
      final result = await categoryApi.createCategory('Snack');

      // Assert - White Box: Validasi conditional branch (status != 201)
      expect(result, isNull);
    });

    test('harus throw ApiFailure dengan message saat DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/categories'),
        response: Response(
          data: {'message': 'Category already exists'},
          statusCode: 409,
          requestOptions: RequestOptions(path: '/categories'),
        ),
      );

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi error handling
      expect(
        () => categoryApi.createCategory('Snack'),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Category already exists' &&
              e.statusCode == 409),
        ),
      );
    });

    test('harus throw ApiFailure generic saat general exception', () async {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(Exception('Network error'));

      // Act & Assert - White Box: Validasi error fallback
      expect(
        () => categoryApi.createCategory('Snack'),
        throwsA(
          predicate((e) =>
              e is ApiFailure && e.message == 'Gagal terhubung ke server'),
        ),
      );
    });
  });

  group('CategoryApi - updateCategory - White Box Testing', () {
    test('harus call PUT /categories/:id dengan data yang benar', () async {
      // Arrange
      final responseData = {
        'id': '1',
        'name': 'Makanan Ringan',
        'description': 'category description',
      };

      when(() => mockDio.put(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/categories/1'),
              ));

      // Act
      await categoryApi.updateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi path parameter dan data
      final captured = verify(() => mockDio.put(
            captureAny(),
            data: captureAny(named: 'data'),
          )).captured;

      final path = captured[0] as String;
      final sentData = captured[1] as Map<String, dynamic>;

      expect(path, equals('/categories/1'));
      expect(sentData['name'], equals('Makanan Ringan'));
      expect(sentData['description'], equals('category description'));
    });

    test('harus return response.data saat status 201', () async {
      // Arrange
      final responseData = {
        'id': '1',
        'name': 'Makanan Ringan',
        'description': 'category description',
      };

      when(() => mockDio.put(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/categories/1'),
              ));

      // Act
      final result = await categoryApi.updateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi data return
      expect(result, equals(responseData));
      expect(result['name'], equals('Makanan Ringan'));
    });

    test('harus return null saat status code bukan 201', () async {
      // Arrange
      when(() => mockDio.put(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: {'error': 'Not Modified'},
                statusCode: 304,
                requestOptions: RequestOptions(path: '/categories/1'),
              ));

      // Act
      final result = await categoryApi.updateCategory('1', 'Makanan Ringan');

      // Assert - White Box: Validasi conditional branch (status != 201)
      expect(result, isNull);
    });

    test('harus throw ApiFailure saat DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/categories/1'),
        response: Response(
          data: {'message': 'Category not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/categories/1'),
        ),
      );

      when(() => mockDio.put(any(), data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi error handling
      expect(
        () => categoryApi.updateCategory('1', 'Makanan Ringan'),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Category not found' &&
              e.statusCode == 404),
        ),
      );
    });
  });
}