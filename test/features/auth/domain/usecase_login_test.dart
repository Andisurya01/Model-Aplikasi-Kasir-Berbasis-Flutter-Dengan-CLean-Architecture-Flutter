// 1. DOMAIN LAYER TEST (Use Case)
// test/domain/usecases/login_test.dart
// ========================================
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';
import 'package:project_skripsi/features/auth/domain/usecase/login.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late Login loginUseCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    loginUseCase = Login(mockRepository);
  });

  group('Login UseCase - White Box Testing', () {
    final testAuth = Auth(
      email: 'test@example.com',
      password: 'password123',
    );

    final expectedAuth = Auth(
      email: 'test@example.com',
      username: 'testuser',
      token: 'fake-token-123',
      status: 'LOGIN SUCCESS',
      message: 'Login berhasil',
    );

    test('harus memanggil authRepository.login dengan parameter yang benar', () async {
      // Arrange
      when(() => mockRepository.login(testAuth))
          .thenAnswer((_) async => expectedAuth);

      // Act
      await loginUseCase.call(testAuth);

      // Assert - White Box: Validasi internal call
      verify(() => mockRepository.login(testAuth)).called(1);
    });

    test('harus mengembalikan Auth object dari repository', () async {
      // Arrange
      when(() => mockRepository.login(testAuth))
          .thenAnswer((_) async => expectedAuth);

      // Act
      final result = await loginUseCase.call(testAuth);

      // Assert - White Box: Validasi data flow
      expect(result, equals(expectedAuth));
      expect(result.token, equals('fake-token-123'));
      expect(result.status, equals('LOGIN SUCCESS'));
    });

    test('harus throw exception jika repository throw exception', () async {
      // Arrange
      when(() => mockRepository.login(testAuth))
          .thenThrow(ApiFailure('Network error', statusCode: 500));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => loginUseCase.call(testAuth),
        throwsA(isA<ApiFailure>()),
      );
    });
  });
}