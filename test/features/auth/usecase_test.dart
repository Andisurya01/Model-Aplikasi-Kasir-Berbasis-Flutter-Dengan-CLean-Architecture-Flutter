import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';
import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';
import 'package:project_skripsi/features/auth/domain/usecase/checking_is_user_exist.dart';
import 'package:project_skripsi/features/auth/domain/usecase/login.dart';
import 'package:project_skripsi/features/auth/domain/usecase/request_otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/reset_password.dart';
import 'package:project_skripsi/features/auth/domain/usecase/verify_otp.dart';

// Mock Repository
class MockAuthRepository extends Mock implements AuthRepository {}
class FakeAuth extends Fake implements Auth {}
class FakeOtpEntity extends Fake implements OtpEntity {}

void main() {
  late MockAuthRepository mockRepository;

  setUpAll(() {
    registerFallbackValue(FakeAuth());
    registerFallbackValue(FakeOtpEntity());
  });

  setUp(() {
    mockRepository = MockAuthRepository();
  });

  group('Login - White Box Testing', () {
    late Login useCase;

    setUp(() {
      useCase = Login(mockRepository);
    });

    test('harus delegate auth entity ke repository.login()', () async {
      // Arrange
      final auth = Auth(email: 'test@test.com', password: 'pass123');
      final mockResponse = Auth(
        email: 'test@test.com',
        token: 'abc123',
        status: 'LOGIN SUCCESS',
      );

      when(() => mockRepository.login(auth))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await useCase(auth);

      // Assert - White Box: Validasi dependency call
      verify(() => mockRepository.login(auth)).called(1);
      expect(result, equals(mockResponse));
      expect(result.token, equals('abc123'));
    });
  });

  group('CheckingIsUserExist - White Box Testing', () {
    late CheckingIsUserExist useCase;

    setUp(() {
      useCase = CheckingIsUserExist(mockRepository);
    });

    test('harus delegate email ke repository.checkIsUserExist()', () async {
      // Arrange
      const email = 'test@test.com';
      when(() => mockRepository.checkIsUserExist(email))
          .thenAnswer((_) async => {});

      // Act
      await useCase(email);

      // Assert - White Box: Validasi parameter passing
      verify(() => mockRepository.checkIsUserExist(email)).called(1);
    });

    test('harus complete tanpa error ketika user exists', () async {
      // Arrange
      const email = 'exists@test.com';
      when(() => mockRepository.checkIsUserExist(email))
          .thenAnswer((_) async => {});

      // Act & Assert - White Box: Validasi return void
      expect(useCase(email), completes);
    });
  });

  group('RequestOtp - White Box Testing', () {
    late RequestOtp useCase;

    setUp(() {
      useCase = RequestOtp(mockRepository);
    });

    test('harus delegate email ke repository.requestOtp()', () async {
      // Arrange
      const email = 'test@test.com';
      final mockOtp = OtpEntity(
        email: email,
        status: 'success',
        message: 'OTP sent',
      );

      when(() => mockRepository.requestOtp(email))
          .thenAnswer((_) async => mockOtp);

      // Act
      final result = await useCase(email);

      // Assert - White Box: Validasi parameter forwarding
      verify(() => mockRepository.requestOtp(email)).called(1);
      expect(result, equals(mockOtp));
      expect(result.email, equals(email));
    });
  });

  group('VerifyOtp - White Box Testing', () {
    late VerifyOtp useCase;

    setUp(() {
      useCase = VerifyOtp(mockRepository);
    });

    test('harus delegate otp entity ke repository.verifyOtp()', () async {
      // Arrange
      final otp = OtpEntity(email: 'test@test.com', code: '123456');
      final mockResponse = OtpEntity(
        email: 'test@test.com',
        code: '123456',
        status: 'success',
      );

      when(() => mockRepository.verifyOtp(otp))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await useCase(otp);

      // Assert - White Box: Validasi entity forwarding
      verify(() => mockRepository.verifyOtp(otp)).called(1);
      expect(result, equals(mockResponse));
      expect(result.status, equals('success'));
    });
  });

  group('ResetPassword - White Box Testing', () {
    late ResetPassword useCase;

    setUp(() {
      useCase = ResetPassword(mockRepository);
    });

    test('harus delegate auth entity ke repository.resetPassword()', () async {
      // Arrange
      final auth = Auth(email: 'test@test.com', password: 'newpass123');
      final mockResponse = Auth(
        email: 'test@test.com',
        status: 'PASSWORD RESET SUCCESS',
        statusCode: 200,
      );

      when(() => mockRepository.resetPassword(auth))
          .thenAnswer((_) async => mockResponse);

      // Act
      final result = await useCase(auth);

      // Assert - White Box: Validasi parameter passing
      verify(() => mockRepository.resetPassword(auth)).called(1);
      expect(result, equals(mockResponse));
      expect(result.status, equals('PASSWORD RESET SUCCESS'));
    });
  });
}