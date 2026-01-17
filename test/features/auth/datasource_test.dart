import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
import 'package:project_skripsi/features/auth/data/models/auth_model.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';

// Mock classes
class MockDio extends Mock implements Dio {}
class FakeRequestOptions extends Fake implements RequestOptions {}

void main() {
  late AuthApi dataSource;
  late MockDio mockDio;

  setUpAll(() {
    registerFallbackValue(FakeRequestOptions());
  });

  setUp(() {
    mockDio = MockDio();
    dataSource = AuthApi(mockDio);
  });

  group('AuthApi - login - White Box Testing', () {
    
    test('harus call dio.post dengan endpoint dan data yang benar', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'pass123');
      final responseData = {'token': 'abc123', 'status': 'LOGIN SUCCESS'};

      when(() => mockDio.post('/auth/login', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/login'),
              ));

      // Act
      await dataSource.login(authModel);

      // Assert - White Box: Validasi endpoint dan data
      verify(() => mockDio.post('/auth/login', data: authModel.toJson())).called(1);
    });

    test('harus return response.data ketika sukses', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'pass123');
      final responseData = {'token': 'abc123', 'status': 'LOGIN SUCCESS'};

      when(() => mockDio.post('/auth/login', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/login'),
              ));

      // Act
      final result = await dataSource.login(authModel);

      // Assert - White Box: Validasi return dari try block
      expect(result, equals(responseData));
    });

    test('harus throw ApiFailure dengan message dari response ketika DioException', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'wrong');
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/login'),
        response: Response(
          data: {'message': 'Invalid credentials'},
          statusCode: 401,
          requestOptions: RequestOptions(path: '/auth/login'),
        ),
      );

      when(() => mockDio.post('/auth/login', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch dengan data['message']
      expect(
        () => dataSource.login(authModel),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Invalid credentials',
        )),
      );
    });

    test('harus throw ApiFailure dengan dio message ketika data null', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'pass123');
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/login'),
        message: 'Connection timeout',
      );

      when(() => mockDio.post('/auth/login', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi else if (e.message != null)
      expect(
        () => dataSource.login(authModel),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Connection timeout',
        )),
      );
    });

    test('harus throw ApiFailure dengan pesan default ketika generic exception', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'pass123');

      when(() => mockDio.post('/auth/login', data: any(named: 'data')))
          .thenThrow(Exception('Unknown error'));

      // Act & Assert - White Box: Validasi generic catch block
      expect(
        () => dataSource.login(authModel),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Gagal terhubung ke server',
        )),
      );
    });
  });

  group('AuthApi - checkIsUserExist - White Box Testing', () {
    
    test('harus return void ketika status 200', () async {
      // Arrange
      const email = 'test@test.com';

      when(() => mockDio.get('/users/email/$email')).thenAnswer(
        (_) async => Response(
          data: {'exists': true},
          statusCode: 200,
          requestOptions: RequestOptions(path: '/users/email/$email'),
        ),
      );

      // Act & Assert - White Box: Validasi if branch (statusCode == 200)
      expect(dataSource.checkIsUserExist(email), completes);
    });

    test('harus throw ApiFailure ketika status bukan 200', () async {
      // Arrange
      const email = 'notfound@test.com';

      when(() => mockDio.get('/users/email/$email')).thenAnswer(
        (_) async => Response(
          data: {'message': 'User not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/users/email/$email'),
        ),
      );

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.checkIsUserExist(email),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus extract message dari Map response ketika DioException', () async {
      // Arrange
      const email = 'test@test.com';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/users/email/$email'),
        response: Response(
          data: {'message': 'User not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/users/email/$email'),
        ),
      );

      when(() => mockDio.get('/users/email/$email')).thenThrow(dioError);

      // Act & Assert - White Box: Validasi if (data.containsKey("message"))
      expect(
        () => dataSource.checkIsUserExist(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'User not found',
        )),
      );
    });

    test('harus handle String response data', () async {
      // Arrange
      const email = 'test@test.com';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/users/email/$email'),
        response: Response(
          data: 'Error string',
          statusCode: 500,
          requestOptions: RequestOptions(path: '/users/email/$email'),
        ),
      );

      when(() => mockDio.get('/users/email/$email')).thenThrow(dioError);

      // Act & Assert - White Box: Validasi else if (data is String)
      expect(
        () => dataSource.checkIsUserExist(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Error string',
        )),
      );
    });

    test('harus use dio message sebagai fallback', () async {
      // Arrange
      const email = 'test@test.com';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/users/email/$email'),
        message: 'Network error',
        response: Response(
          data: {},
          statusCode: 500,
          requestOptions: RequestOptions(path: '/users/email/$email'),
        ),
      );

      when(() => mockDio.get('/users/email/$email')).thenThrow(dioError);

      // Act & Assert - White Box: Validasi else branch (e.message)
      expect(
        () => dataSource.checkIsUserExist(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Network error',
        )),
      );
    });
  });

  group('AuthApi - requestOtp - White Box Testing', () {
    
    test('harus return OtpEntity ketika status 200', () async {
      // Arrange
      const email = 'test@test.com';
      final responseData = {'message': 'OTP sent to email'};

      when(() => mockDio.post('/auth/otp/generate', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/otp/generate'),
              ));

      // Act
      final result = await dataSource.requestOtp(email);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result, isA<OtpEntity>());
      expect(result.email, equals(email));
      expect(result.status, equals('success'));
      expect(result.message, equals('OTP sent to email'));
    });

    test('harus return OtpEntity ketika status 201', () async {
      // Arrange
      const email = 'test@test.com';
      final responseData = {'message': 'OTP created'};

      when(() => mockDio.post('/auth/otp/generate', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/auth/otp/generate'),
              ));

      // Act
      final result = await dataSource.requestOtp(email);

      // Assert - White Box: Validasi if branch (statusCode == 201)
      expect(result.status, equals('success'));
    });

    test('harus throw ApiFailure ketika status bukan 200/201', () async {
      // Arrange
      const email = 'test@test.com';

      when(() => mockDio.post('/auth/otp/generate', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: {'message': 'Rate limit exceeded'},
                statusCode: 429,
                requestOptions: RequestOptions(path: '/auth/otp/generate'),
              ));

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.requestOtp(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Rate limit exceeded',
        )),
      );
    });

    test('harus throw ApiFailure dengan message dari response ketika DioException dengan response', () async {
      // Arrange
      const email = 'test@test.com';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/otp/generate'),
        response: Response(
          data: {'message': 'Email not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/auth/otp/generate'),
        ),
      );

      when(() => mockDio.post('/auth/otp/generate', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi if (e.response != null)
      expect(
        () => dataSource.requestOtp(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Email not found',
        )),
      );
    });

    test('harus throw ApiFailure dengan network error ketika DioException tanpa response', () async {
      // Arrange
      const email = 'test@test.com';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/otp/generate'),
        message: 'Connection refused',
      );

      when(() => mockDio.post('/auth/otp/generate', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi else branch (no response)
      expect(
        () => dataSource.requestOtp(email),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          contains('Network error'),
        )),
      );
    });
  });

  group('AuthApi - verifyOtp - White Box Testing', () {
    
    test('harus return OtpEntity ketika status 200', () async {
      // Arrange
      final otp = OtpEntity(email: 'test@test.com', code: '123456');
      final responseData = {'message': 'OTP verified'};

      when(() => mockDio.post('/auth/otp/verify', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/otp/verify'),
              ));

      // Act
      final result = await dataSource.verifyOtp(otp);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result.email, equals(otp.email));
      expect(result.code, equals(otp.code));
      expect(result.status, equals('success'));
    });

    test('harus call dio.post dengan email dan code yang benar', () async {
      // Arrange
      final otp = OtpEntity(email: 'test@test.com', code: '123456');
      final responseData = {'message': 'Verified'};

      when(() => mockDio.post('/auth/otp/verify', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/auth/otp/verify'),
              ));

      // Act
      await dataSource.verifyOtp(otp);

      // Assert - White Box: Validasi data yang dikirim
      final captured = verify(() => mockDio.post(
        '/auth/otp/verify',
        data: captureAny(named: 'data'),
      )).captured.single as Map<String, dynamic>;

      expect(captured['email'], equals(otp.email));
      expect(captured['code'], equals(otp.code));
    });

    test('harus throw ApiFailure ketika status bukan 200/201', () async {
      // Arrange
      final otp = OtpEntity(email: 'test@test.com', code: 'wrong');

      when(() => mockDio.post('/auth/otp/verify', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: {'message': 'Invalid OTP'},
                statusCode: 400,
                requestOptions: RequestOptions(path: '/auth/otp/verify'),
              ));

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.verifyOtp(otp),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus throw ApiFailure ketika DioException dengan response', () async {
      // Arrange
      final otp = OtpEntity(email: 'test@test.com', code: '123456');
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/auth/otp/verify'),
        response: Response(
          data: {'message': 'OTP expired'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/auth/otp/verify'),
        ),
      );

      when(() => mockDio.post('/auth/otp/verify', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi if (e.response != null)
      expect(
        () => dataSource.verifyOtp(otp),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'OTP expired',
        )),
      );
    });
  });

  group('AuthApi - resetPassword - White Box Testing', () {
    
    test('harus return response.data ketika status 200', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'newpass');
      final responseData = {'status': 'PASSWORD RESET SUCCESS'};

      when(() => mockDio.post('/users/reset_password', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 200,
                requestOptions: RequestOptions(path: '/users/reset_password'),
              ));

      // Act
      final result = await dataSource.resetPassword(authModel);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result, equals(responseData));
    });

    test('harus return response.data ketika status 201', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'newpass');
      final responseData = {'status': 'PASSWORD RESET SUCCESS'};

      when(() => mockDio.post('/users/reset_password', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: responseData,
                statusCode: 201,
                requestOptions: RequestOptions(path: '/users/reset_password'),
              ));

      // Act
      final result = await dataSource.resetPassword(authModel);

      // Assert - White Box: Validasi if branch (statusCode == 201)
      expect(result, equals(responseData));
    });

    test('harus throw ApiFailure ketika status bukan 200/201', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'newpass');

      when(() => mockDio.post('/users/reset_password', data: any(named: 'data')))
          .thenAnswer((_) async => Response(
                data: {'message': 'Invalid token'},
                statusCode: 400,
                requestOptions: RequestOptions(path: '/users/reset_password'),
              ));

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.resetPassword(authModel),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus throw ApiFailure dengan message dari response ketika DioException', () async {
      // Arrange
      final authModel = AuthModel(email: 'test@test.com', password: 'newpass');
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/users/reset_password'),
        response: Response(
          data: {'message': 'Weak password'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/users/reset_password'),
        ),
      );

      when(() => mockDio.post('/users/reset_password', data: any(named: 'data')))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch
      expect(
        () => dataSource.resetPassword(authModel),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Weak password',
        )),
      );
    });
  });
}