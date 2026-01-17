import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/services/local_storage_service.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
import 'package:project_skripsi/features/auth/domain/entities/otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/checking_is_user_exist.dart';
import 'package:project_skripsi/features/auth/domain/usecase/login.dart';
import 'package:project_skripsi/features/auth/domain/usecase/request_otp.dart';
import 'package:project_skripsi/features/auth/domain/usecase/reset_password.dart';
import 'package:project_skripsi/features/auth/domain/usecase/verify_otp.dart';
import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';

// Mock classes
class MockLogin extends Mock implements Login {}

class MockCheckingIsUserExist extends Mock implements CheckingIsUserExist {}

class MockRequestOtp extends Mock implements RequestOtp {}

class MockVerifyOtp extends Mock implements VerifyOtp {}

class MockResetPassword extends Mock implements ResetPassword {}

class MockLocalStorageService extends Mock implements LocalStorageService {}

class FakeAuth extends Fake implements Auth {}

class FakeOtpEntity extends Fake implements OtpEntity {}

void main() {
  late AuthController controller;
  late MockLogin mockLogin;
  late MockCheckingIsUserExist mockCheckUserExist;
  late MockRequestOtp mockRequestOtp;
  late MockVerifyOtp mockVerifyOtp;
  late MockResetPassword mockResetPassword;
  late MockLocalStorageService mockStorage;

  setUpAll(() {
    registerFallbackValue(FakeAuth());
    registerFallbackValue(FakeOtpEntity());
  });

  setUp(() {
    mockLogin = MockLogin();
    mockCheckUserExist = MockCheckingIsUserExist();
    mockRequestOtp = MockRequestOtp();
    mockVerifyOtp = MockVerifyOtp();
    mockResetPassword = MockResetPassword();
    mockStorage = MockLocalStorageService();

    Get.testMode = true;

    // Mock default storage values
    when(() => mockStorage.getToken()).thenReturn(null);
    when(() => mockStorage.isLoggedIn()).thenReturn(false);

    controller = AuthController(
      mockLogin,
      mockStorage,
      mockCheckUserExist,
      mockRequestOtp,
      mockVerifyOtp,
      mockResetPassword,
    );
  });

  tearDown(() {
    Get.reset();
  });

  group('AuthController - checkToken - White Box Testing', () {
    test('harus set isLoggedIn true ketika token dan loggedIn tersedia', () {
      // Arrange
      when(() => mockStorage.getToken()).thenReturn('valid_token');
      when(() => mockStorage.isLoggedIn()).thenReturn(true);

      // Act
      controller.checkToken();

      // Assert - White Box: Validasi if branch (token != null && loggedIn)
      expect(controller.isLoggedIn.value, isTrue);
    });

    test('harus tetap false ketika token null', () {
      // Arrange
      when(() => mockStorage.getToken()).thenReturn(null);
      when(() => mockStorage.isLoggedIn()).thenReturn(true);

      // Act
      controller.checkToken();

      // Assert - White Box: Validasi conditional (token == null)
      expect(controller.isLoggedIn.value, isFalse);
    });

    test('harus tetap false ketika loggedIn false', () {
      // Arrange
      when(() => mockStorage.getToken()).thenReturn('token');
      when(() => mockStorage.isLoggedIn()).thenReturn(false);

      // Act
      controller.checkToken();

      // Assert - White Box: Validasi conditional (loggedIn == false)
      expect(controller.isLoggedIn.value, isFalse);
    });
  });

  group('AuthController - login - White Box Testing', () {
    test('harus call loginUseCase dengan Auth entity', () async {
      // Arrange
      const email = 'test@test.com';
      const password = 'pass123';

      final mockAuth = Auth(
        email: email,
        password: password,
        status: 'LOGIN SUCCESS',
        token: 'abc123',
        role: 'cashier',
      );

      when(() => mockLogin(any())).thenAnswer((_) async => mockAuth);
      when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
      when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});
      when(() => mockStorage.saveRole(any())).thenAnswer((_) async => {});

      // Act
      controller.login(email, password);
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi parameter Auth construction
      final captured =
          verify(() => mockLogin(captureAny())).captured.single as Auth;
      expect(captured.email, equals(email));
      expect(captured.password, equals(password));
    });

    test('harus save token dan role ketika login sukses', () async {
      // Arrange
      final mockAuth = Auth(
        email: 'test@test.com',
        status: 'LOGIN SUCCESS',
        token: 'abc123',
        role: 'cashier',
      );

      when(() => mockLogin(any())).thenAnswer((_) async => mockAuth);
      when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
      when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});
      when(() => mockStorage.saveRole(any())).thenAnswer((_) async => {});

      // Act
      controller.login('test@test.com', 'pass123');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi if branch (status == 'LOGIN SUCCESS')
      verify(() => mockStorage.saveToken('abc123')).called(1);
      verify(() => mockStorage.setLoggedIn(true)).called(1);
      verify(() => mockStorage.saveRole('cashier')).called(1);
    });

    test('harus set isLoggedIn true ketika login sukses', () async {
      // Arrange
      final mockAuth = Auth(
        status: 'LOGIN SUCCESS',
        token: 'abc123',
        role: 'cashier',
        email: 'email@gmail.com',
      );

      when(() => mockLogin(any())).thenAnswer((_) async => mockAuth);
      when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
      when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});
      when(() => mockStorage.saveRole(any())).thenAnswer((_) async => {});

      // Act
      controller.login('test@test.com', 'pass123');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi state update
      expect(controller.isLoggedIn.value, isTrue);
    });

    test('harus set errorMessage ketika status bukan LOGIN SUCCESS', () async {
      // Arrange
      final mockAuth = Auth(
        status: 'FAILED',
        message: 'Invalid credentials',
        email: 'email@gmail.com',
      );

      when(() => mockLogin(any())).thenAnswer((_) async => mockAuth);

      // Act
      controller.login('test@test.com', 'wrong');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi else branch
      expect(controller.errorMessage.value, equals('Invalid credentials'));
    });

    test('harus set errorMessage ketika ApiFailure', () async {
      // Arrange
      when(() => mockLogin(any())).thenThrow(ApiFailure('Server error'));

      // Act
      controller.login('test@test.com', 'pass123');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi ApiFailure catch block
      expect(controller.errorMessage.value, equals('Server error'));
    });

    test('harus set errorMessage ketika generic exception', () async {
      // Arrange
      when(() => mockLogin(any())).thenThrow(Exception('Unknown'));

      // Act
      controller.login('test@test.com', 'pass123');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi generic catch block
      expect(
        controller.errorMessage.value,
        equals('Terjadi kesalahan tidak terduga'),
      );
    });

    test('harus set isLoading false di finally block', () async {
      // Arrange
      when(() => mockLogin(any())).thenThrow(Exception('Error'));

      // Act
      controller.login('test@test.com', 'pass123');
      await Future.delayed(Duration.zero);

      // Assert - White Box: Validasi cleanup di finally
      expect(controller.isLoading.value, isFalse);
    });
  });

  group('AuthController - checkEmail - White Box Testing', () {
    test('harus call checkingIsUserExist dengan email', () async {
      // Arrange
      const email = 'test@test.com';
      when(() => mockCheckUserExist(email)).thenAnswer((_) async => {});

      // Act
      await controller.checkEmail(email);

      // Assert - White Box: Validasi parameter passing
      verify(() => mockCheckUserExist(email)).called(1);
    });

    test('harus clear errorMessage saat mulai check', () async {
      // Arrange
      controller.errorMessage.value = 'Previous error';
      when(() => mockCheckUserExist(any())).thenAnswer((_) async => {});

      // Act
      await controller.checkEmail('test@test.com');

      // Assert - White Box: Validasi state cleanup
      expect(controller.errorMessage.value, equals(''));
    });

    test('harus set errorMessage ketika ApiFailure', () async {
      // Arrange
      when(
        () => mockCheckUserExist(any()),
      ).thenThrow(ApiFailure('User not found'));

      // Act
      await controller.checkEmail('test@test.com');

      // Assert - White Box: Validasi ApiFailure catch
      expect(controller.errorMessage.value, equals('User not found'));
    });

    test('harus set errorMessage ketika generic exception', () async {
      // Arrange
      when(() => mockCheckUserExist(any())).thenThrow(Exception('Error'));

      // Act
      await controller.checkEmail('test@test.com');

      // Assert - White Box: Validasi generic catch
      expect(
        controller.errorMessage.value,
        equals('Terjadi kesalahan tak terduga'),
      );
    });

    test('harus set isLoading false di finally', () async {
      // Arrange
      when(() => mockCheckUserExist(any())).thenThrow(Exception('Error'));

      // Act
      await controller.checkEmail('test@test.com');

      // Assert - White Box: Validasi finally block
      expect(controller.isLoading.value, isFalse);
    });
  });

  group('AuthController - requestOtp - White Box Testing', () {
    test('harus call requestOtpUsecase dengan email', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      final mockOtp = OtpEntity(
        email: 'test@test.com',
        status: 'success',
        message: 'OTP sent',
      );

      when(() => mockRequestOtp(any())).thenAnswer((_) async => mockOtp);

      // Act
      await controller.requestOtp();

      // Assert - White Box: Validasi parameter passing
      verify(() => mockRequestOtp('test@test.com')).called(1);
    });

    test('harus set isLoading dengan benar', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      final mockOtp = OtpEntity(email: 'test@test.com', status: 'success');

      when(() => mockRequestOtp(any())).thenAnswer((_) async => mockOtp);

      // Act
      final future = controller.requestOtp();

      // Assert - White Box: Validasi loading states
      expect(controller.isLoading.value, isTrue);

      await future;

      expect(controller.isLoading.value, isFalse);
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      when(() => mockRequestOtp(any())).thenThrow(ApiFailure('Rate limit'));

      // Act
      await controller.requestOtp();

      // Assert - White Box: Validasi ApiFailure catch
      expect(controller.isLoading.value, isFalse);
    });
  });

  group('AuthController - verifyOtp - White Box Testing', () {
    test('harus construct OtpEntity dengan email dan code', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      controller.otp.value = '123456';

      final mockOtp = OtpEntity(
        email: 'test@test.com',
        code: '123456',
        status: 'success',
      );

      when(() => mockVerifyOtp(any())).thenAnswer((_) async => mockOtp);

      // Act
      await controller.verifyOtp();

      // Assert - White Box: Validasi entity construction
      final captured =
          verify(() => mockVerifyOtp(captureAny())).captured.single
              as OtpEntity;
      expect(captured.email, equals('test@test.com'));
      expect(captured.code, equals('123456'));
    });

    test('harus set isLoading false di finally', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      controller.otp.value = '123456';

      when(() => mockVerifyOtp(any())).thenThrow(ApiFailure('Invalid OTP'));

      // Act
      await controller.verifyOtp();

      // Assert - White Box: Validasi cleanup
      expect(controller.isLoading.value, isFalse);
    });
  });

  group('AuthController - resetPassword - White Box Testing', () {
    test('harus call resetPasswordUsecase dengan Auth entity', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      const password = 'newpass123';

      final mockAuth = Auth(
        email: 'test@test.com',
        status: 'PASSWORD RESET SUCCESS',
        message: 'Password updated',
        statusCode: 200,
      );

      when(() => mockResetPassword(any())).thenAnswer((_) async => mockAuth);

      // Act
      await controller.resetPassword(password);

      // Assert - White Box: Validasi parameter construction
      final captured =
          verify(() => mockResetPassword(captureAny())).captured.single as Auth;
      expect(captured.email, equals('test@test.com'));
      expect(captured.password, equals(password));
    });

    test('harus handle status PASSWORD RESET SUCCESS', () async {
      // Arrange
      controller.email.value = 'test@test.com';

      final mockAuth = Auth(
        status: 'PASSWORD RESET SUCCESS',
        message: 'Success',
        statusCode: 200,
        email: 'email@gmail.com',
      );

      when(() => mockResetPassword(any())).thenAnswer((_) async => mockAuth);

      // Act
      await controller.resetPassword('newpass');

      // Assert - White Box: Validasi if branch (status == 'PASSWORD RESET SUCCESS')
      expect(controller.isLoading.value, isFalse);
    });

    test('harus handle ApiFailure', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      when(
        () => mockResetPassword(any()),
      ).thenThrow(ApiFailure('Weak password'));

      // Act
      await controller.resetPassword('weak');

      // Assert - White Box: Validasi ApiFailure catch
      expect(controller.isLoading.value, isFalse);
    });

    test('harus set isLoading false di finally', () async {
      // Arrange
      controller.email.value = 'test@test.com';
      when(() => mockResetPassword(any())).thenThrow(Exception('Error'));

      // Act
      await controller.resetPassword('pass');

      // Assert - White Box: Validasi finally
      expect(controller.isLoading.value, isFalse);
    });
  });

  group('AuthController - logout - White Box Testing', () {
    test('harus clear token dan set loggedIn false', () {
      // Arrange
      when(() => mockStorage.clearToken()).thenAnswer((_) async => {});
      when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

      // Act
      controller.logout();

      // Assert - White Box: Validasi cleanup operations
      verify(() => mockStorage.clearToken()).called(1);
      verify(() => mockStorage.setLoggedIn(false)).called(1);
    });

    test('harus set isLoggedIn false', () {
      // Arrange
      controller.isLoggedIn.value = true;
      when(() => mockStorage.clearToken()).thenAnswer((_) async => {});
      when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

      // Act
      controller.logout();

      // Assert - White Box: Validasi state update
      expect(controller.isLoggedIn.value, isFalse);
    });
  });
}
