import 'package:dio/dio.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/auth/data/models/auth_model.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late AuthApi authApi;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    authApi = AuthApi(mockDio);
  });

  group('AuthApi - White Box Testing', () {
    final testModel = AuthModel(
      email: 'test@example.com',
      password: 'password123',
    );

    test('harus call POST /auth/login dengan data yang benar', () async {
      // Arrange
      final responseData = {
        'user': {
          'id': '1',
          'username': 'testuser',
          'email': 'test@example.com',
        },
        'data': {'token': 'fake-token-123'},
        'statusCode': 200,
        'message': 'Login berhasil',
        'status': 'LOGIN SUCCESS',
      };

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/login'),
              ));

      // Act
      await authApi.login(testModel);

      // Assert - White Box: Validasi HTTP request details
      verify(() => mockDio.post(
            '/auth/login',
            data: {'email': 'test@example.com', 'password': 'password123'},
          )).called(1);
    });

    test('harus parse response data menjadi AuthModel dengan benar', () async {
      // Arrange
      final responseData = {
        'user': {
          'id': '1',
          'username': 'testuser',
          'email': 'test@example.com',
        },
        'data': {'token': 'fake-token-123'},
        'statusCode': 200,
        'message': 'Login berhasil',
        'status': 'LOGIN SUCCESS',
      };

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/login'),
              ));

      // Act
      final result = await authApi.login(testModel);

      // Assert - White Box: Validasi parsing logic
      expect(result.id, equals('1'));
      expect(result.username, equals('testuser'));
      expect(result.email, equals('test@example.com'));
      expect(result.token, equals('fake-token-123'));
      expect(result.status, equals('LOGIN SUCCESS'));
    });

    test('harus throw ApiFailure dengan message dari response saat DioException', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/login'),
        response: Response(
          data: {'message': 'Email atau password salah'},
          statusCode: 401,
          requestOptions: RequestOptions(path: '/auth/login'),
        ),
      );

      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi error handling path 1
      expect(
        () => authApi.login(testModel),
        throwsA(
          predicate((e) =>
              e is ApiFailure &&
              e.message == 'Email atau password salah' &&
              e.statusCode == 401),
        ),
      );
    });

    test('harus throw ApiFailure generic saat catch general exception', () async {
      // Arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(Exception('Unknown error'));

      // Act & Assert - White Box: Validasi error handling path 2
      expect(
        () => authApi.login(testModel),
        throwsA(
          predicate((e) =>
              e is ApiFailure && e.message == 'Gagal terhubung ke server'),
        ),
      );
    });
  });
}