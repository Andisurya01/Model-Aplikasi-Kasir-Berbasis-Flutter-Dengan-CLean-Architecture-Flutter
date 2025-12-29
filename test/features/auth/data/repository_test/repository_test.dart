import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
import 'package:project_skripsi/features/auth/data/models/auth_model.dart';
import 'package:project_skripsi/features/auth/data/repositories/api_login_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';

class MockAuthApi extends Mock implements AuthApi {}

void main() {
  late ApiAuthRepository repository;
  late MockAuthApi mockAuthApi;

  setUp(() {
    mockAuthApi = MockAuthApi();
    repository = ApiAuthRepository(mockAuthApi);
  });

  group('ApiAuthRepository - White Box Testing', () {
    final testAuthModel = AuthModel(
      email: 'test@example.com',
      password: 'password123',
    );

    final testAuth = Auth(email: 'test@example.com', password: 'password123');

    final responseModel = AuthModel(
      username: 'testuser',
      email: 'test@example.com',
      password: 'password123',
      token: 'fake-token-123',
      status: 'LOGIN SUCCESS',
      message: 'Login berhasil',
    );

    test('harus convert Auth entity ke AuthModel sebelum call API', () async {
      // Arrange
      when(
        () => mockAuthApi.login(any()),
      ).thenAnswer((_) async => responseModel);

      // Act
      await repository.login(testAuth);

      // Assert - White Box: Validasi conversion logic
      final captured = verify(() => mockAuthApi.login(captureAny())).captured;
      final capturedModel = captured.first as AuthModel;
      expect(capturedModel.email, equals(testAuth.email));
      expect(capturedModel.password, equals(testAuth.password));
    });

    test('harus convert AuthModel response ke Auth entity', () async {
      // Arrange
      when(
        () => mockAuthApi.login(any()),
      ).thenAnswer((_) async => responseModel);

      // Act
      final result = await repository.login(testAuth);

      // Assert - White Box: Validasi mapping semua field
      expect(result.username, equals(responseModel.username));
      expect(result.email, equals(responseModel.email));
      expect(result.token, equals(responseModel.token));
      expect(result.status, equals(responseModel.status));
      expect(result.message, equals(responseModel.message));
    });

    test('harus propagate ApiFailure dari AuthApi', () async {
      // Arrange
      when(
        () => mockAuthApi.login(any()),
      ).thenThrow(ApiFailure('Invalid credentials', statusCode: 401));

      // Act & Assert - White Box: Validasi error handling path
      expect(
        () => repository.login(testAuth),
        throwsA(
          predicate(
            (e) =>
                e is ApiFailure &&
                e.message == 'Invalid credentials' &&
                e.statusCode == 401,
          ),
        ),
      );
    });
  });
}
