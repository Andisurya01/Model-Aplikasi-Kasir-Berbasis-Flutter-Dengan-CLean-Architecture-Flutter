// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
// import 'package:project_skripsi/features/auth/domain/usecase/login.dart';
// import 'package:project_skripsi/features/auth/presentation/controllers/auth_controller.dart';

// class MockLoginUseCase extends Mock implements Login {}
// class MockStorage extends Mock implements Storage {}

// void main() {
//   late AuthController controller;
//   late MockLoginUseCase mockLoginUseCase;
//   late MockStorage mockStorage;

//   setUp(() {
//     mockLoginUseCase = MockLoginUseCase();
//     mockStorage = MockStorage();
//     controller = AuthController(
//       loginUseCase: mockLoginUseCase,
//       storage: mockStorage,
//     );
//   });

//   group('group name', () {
    
//   });('AuthController.login - White Box Testing', () {
//     const testEmail = 'test@example.com';
//     const testPassword = 'password123';

//     final successAuth = Auth(
//       email: testEmail,
//       username: 'testuser',
//       token: 'fake-token-123',
//       status: 'LOGIN SUCCESS',
//       message: 'Login berhasil',
//     );

//     test('harus set isLoading true saat login dimulai', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenAnswer((_) async => successAuth);
//       when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
//       when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

//       // Act
//       controller.login(testEmail, testPassword);
      
//       // Assert - White Box: Validasi state management
//       expect(controller.isLoading.value, true);
//     });

//     test('harus call loginUseCase dengan Auth object yang benar', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenAnswer((_) async => successAuth);
//       when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
//       when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi business logic flow
//       final captured = verify(() => mockLoginUseCase.call(captureAny())).captured;
//       final capturedAuth = captured.first as Auth;
//       expect(capturedAuth.email, equals(testEmail));
//       expect(capturedAuth.password, equals(testPassword));
//     });

//     test('harus save token dan navigate saat status LOGIN SUCCESS', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenAnswer((_) async => successAuth);
//       when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
//       when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi success path
//       verify(() => mockStorage.saveToken('fake-token-123')).called(1);
//       verify(() => mockStorage.setLoggedIn(true)).called(1);
//       expect(controller.isLoggedIn.value, true);
//     });

//     test('harus set errorMessage saat backend return 200 tapi status bukan SUCCESS', () async {
//       // Arrange
//       final failedAuth = Auth(
//         email: testEmail,
//         status: 'LOGIN FAILED',
//         message: 'Akun belum diverifikasi',
//       );

//       when(() => mockLoginUseCase.call(any()))
//           .thenAnswer((_) async => failedAuth);

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi conditional branch
//       expect(controller.errorMessage.value, equals('Akun belum diverifikasi'));
//       verifyNever(() => mockStorage.saveToken(any()));
//       verifyNever(() => mockStorage.setLoggedIn(any()));
//     });

//     test('harus handle ApiFailure dan show dialog', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenThrow(ApiFailure('Invalid credentials', statusCode: 401));

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi error handling path
//       expect(controller.errorMessage.value, equals('Invalid credentials'));
//       expect(controller.isLoading.value, false);
//     });

//     test('harus handle unexpected exception', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenThrow(Exception('Unexpected error'));

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi fallback error path
//       expect(controller.errorMessage.value, equals('Terjadi kesalahan tidak terduga'));
//       expect(controller.isLoading.value, false);
//     });

//     test('harus set isLoading false di finally block', () async {
//       // Arrange
//       when(() => mockLoginUseCase.call(any()))
//           .thenThrow(ApiFailure('Error'));

//       // Act
//       await controller.login(testEmail, testPassword);

//       // Assert - White Box: Validasi cleanup logic
//       expect(controller.isLoading.value, false);
//     });
//   });
// }