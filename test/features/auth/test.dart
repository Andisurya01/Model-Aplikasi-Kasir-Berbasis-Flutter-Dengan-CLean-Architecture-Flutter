// // ========================================
// // 1. DOMAIN LAYER TEST (Use Case)
// // test/domain/usecases/login_test.dart
// // ========================================
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/core/utils/api_failure.dart';
// import 'package:project_skripsi/features/auth/data/datasources/auth_api.dart';
// import 'package:project_skripsi/features/auth/data/models/auth_model.dart';
// import 'package:project_skripsi/features/auth/data/repositories/api_login_repository.dart';
// import 'package:project_skripsi/features/auth/domain/entities/auth.dart';
// import 'package:project_skripsi/features/auth/domain/repositories/auth_repository.dart';
// import 'package:project_skripsi/features/auth/domain/usecase/login.dart';

// class MockAuthRepository extends Mock implements AuthRepository {}

// void main() {
//   late Login loginUseCase;
//   late MockAuthRepository mockRepository;

//   setUp(() {
//     mockRepository = MockAuthRepository();
//     loginUseCase = Login(mockRepository);
//   });

//   group('Login UseCase - White Box Testing', () {
//     final testAuth = Auth(
//       email: 'test@example.com',
//       password: 'password123',
//     );

//     final expectedAuth = Auth(
//       email: 'test@example.com',
//       username: 'testuser',
//       token: 'fake-token-123',
//       status: 'LOGIN SUCCESS',
//       message: 'Login berhasil',
//     );

//     test('harus memanggil authRepository.login dengan parameter yang benar', () async {
//       // Arrange
//       when(() => mockRepository.login(any()))
//           .thenAnswer((_) async => expectedAuth);

//       // Act
//       await loginUseCase.call(testAuth);

//       // Assert - White Box: Validasi internal call
//       verify(() => mockRepository.login(testAuth)).called(1);
//     });

//     test('harus mengembalikan Auth object dari repository', () async {
//       // Arrange
//       when(() => mockRepository.login(any()))
//           .thenAnswer((_) async => expectedAuth);

//       // Act
//       final result = await loginUseCase.call(testAuth);

//       // Assert - White Box: Validasi data flow
//       expect(result, equals(expectedAuth));
//       expect(result.token, equals('fake-token-123'));
//       expect(result.status, equals('LOGIN SUCCESS'));
//     });

//     test('harus throw exception jika repository throw exception', () async {
//       // Arrange
//       when(() => mockRepository.login(any()))
//           .thenThrow(ApiFailure('Network error', statusCode: 500));

//       // Act & Assert - White Box: Validasi error propagation
//       expect(
//         () => loginUseCase.call(testAuth),
//         throwsA(isA<ApiFailure>()),
//       );
//     });
//   });
// }

// // ========================================
// // 2. DATA LAYER TEST (Repository)
// // test/data/repositories/auth_repository_test.dart
// // ========================================

// class MockAuthApi extends Mock implements AuthApi {}

// void main() {
//   late ApiAuthRepository repository;
//   late MockAuthApi mockAuthApi;

//   setUp(() {
//     mockAuthApi = MockAuthApi();
//     repository = ApiAuthRepository(mockAuthApi);
//   });

//   group('ApiAuthRepository - White Box Testing', () {
//     final testAuthModel = AuthModel(
//       email: 'test@example.com',
//       password: 'password123',
//     );

//     final testAuth = Auth(
//       email: 'test@example.com',
//       password: 'password123',
//     );

//     final responseModel = AuthModel(
//       username: 'testuser',
//       email: 'test@example.com',
//       password: 'password123',
//       token: 'fake-token-123',
//       status: 'LOGIN SUCCESS',
//       message: 'Login berhasil',
//     );

//     test('harus convert Auth entity ke AuthModel sebelum call API', () async {
//       // Arrange
//       when(() => mockAuthApi.login(any()))
//           .thenAnswer((_) async => responseModel);

//       // Act
//       await repository.login(testAuth);

//       // Assert - White Box: Validasi conversion logic
//       final captured = verify(() => mockAuthApi.login(captureAny())).captured;
//       final capturedModel = captured.first as AuthModel;
//       expect(capturedModel.email, equals(testAuth.email));
//       expect(capturedModel.password, equals(testAuth.password));
//     });

//     test('harus convert AuthModel response ke Auth entity', () async {
//       // Arrange
//       when(() => mockAuthApi.login(any()))
//           .thenAnswer((_) async => responseModel);

//       // Act
//       final result = await repository.login(testAuth);

//       // Assert - White Box: Validasi mapping semua field
//       expect(result.username, equals(responseModel.username));
//       expect(result.email, equals(responseModel.email));
//       expect(result.token, equals(responseModel.token));
//       expect(result.status, equals(responseModel.status));
//       expect(result.message, equals(responseModel.message));
//     });

//     test('harus propagate ApiFailure dari AuthApi', () async {
//       // Arrange
//       when(() => mockAuthApi.login(any()))
//           .thenThrow(ApiFailure('Invalid credentials', statusCode: 401));

//       // Act & Assert - White Box: Validasi error handling path
//       expect(
//         () => repository.login(testAuth),
//         throwsA(
//           predicate((e) =>
//               e is ApiFailure &&
//               e.message == 'Invalid credentials' &&
//               e.statusCode == 401),
//         ),
//       );
//     });
//   });
// }

// // ========================================
// // 3. DATA SOURCE TEST (API)
// // test/data/datasources/auth_api_test.dart
// // ========================================

// class MockDio extends Mock implements Dio {}

// void main() {
//   late AuthApi authApi;
//   late MockDio mockDio;

//   setUp(() {
//     mockDio = MockDio();
//     authApi = AuthApi(mockDio);
//   });

//   group('AuthApi - White Box Testing', () {
//     final testModel = AuthModel(
//       email: 'test@example.com',
//       password: 'password123',
//     );

//     test('harus call POST /auth/login dengan data yang benar', () async {
//       // Arrange
//       final responseData = {
//         'user': {
//           'id': '1',
//           'username': 'testuser',
//           'email': 'test@example.com',
//         },
//         'data': {'token': 'fake-token-123'},
//         'statusCode': 200,
//         'message': 'Login berhasil',
//         'status': 'LOGIN SUCCESS',
//       };

//       when(() => mockDio.post(any(), data: any(named: 'data')))
//           .thenAnswer((_) async => Response(
//                 data: responseData,
//                 statusCode: 200,
//                 requestOptions: RequestOptions(path: '/auth/login'),
//               ));

//       // Act
//       await authApi.login(testModel);

//       // Assert - White Box: Validasi HTTP request details
//       verify(() => mockDio.post(
//             '/auth/login',
//             data: {'email': 'test@example.com', 'password': 'password123'},
//           )).called(1);
//     });

//     test('harus parse response data menjadi AuthModel dengan benar', () async {
//       // Arrange
//       final responseData = {
//         'user': {
//           'id': '1',
//           'username': 'testuser',
//           'email': 'test@example.com',
//         },
//         'data': {'token': 'fake-token-123'},
//         'statusCode': 200,
//         'message': 'Login berhasil',
//         'status': 'LOGIN SUCCESS',
//       };

//       when(() => mockDio.post(any(), data: any(named: 'data')))
//           .thenAnswer((_) async => Response(
//                 data: responseData,
//                 statusCode: 200,
//                 requestOptions: RequestOptions(path: '/auth/login'),
//               ));

//       // Act
//       final result = await authApi.login(testModel);

//       // Assert - White Box: Validasi parsing logic
//       expect(result.id, equals('1'));
//       expect(result.username, equals('testuser'));
//       expect(result.email, equals('test@example.com'));
//       expect(result.token, equals('fake-token-123'));
//       expect(result.status, equals('LOGIN SUCCESS'));
//     });

//     test('harus throw ApiFailure dengan message dari response saat DioException', () async {
//       // Arrange
//       final dioError = DioException(
//         requestOptions: RequestOptions(path: '/auth/login'),
//         response: Response(
//           data: {'message': 'Email atau password salah'},
//           statusCode: 401,
//           requestOptions: RequestOptions(path: '/auth/login'),
//         ),
//       );

//       when(() => mockDio.post(any(), data: any(named: 'data')))
//           .thenThrow(dioError);

//       // Act & Assert - White Box: Validasi error handling path 1
//       expect(
//         () => authApi.login(testModel),
//         throwsA(
//           predicate((e) =>
//               e is ApiFailure &&
//               e.message == 'Email atau password salah' &&
//               e.statusCode == 401),
//         ),
//       );
//     });

//     test('harus throw ApiFailure generic saat catch general exception', () async {
//       // Arrange
//       when(() => mockDio.post(any(), data: any(named: 'data')))
//           .thenThrow(Exception('Unknown error'));

//       // Act & Assert - White Box: Validasi error handling path 2
//       expect(
//         () => authApi.login(testModel),
//         throwsA(
//           predicate((e) =>
//               e is ApiFailure && e.message == 'Gagal terhubung ke server'),
//         ),
//       );
//     });
//   });
// }

// // ========================================
// // 4. PRESENTATION LAYER TEST (Controller)
// // test/presentation/controllers/auth_controller_test.dart
// // ========================================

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

//   group('AuthController.login - White Box Testing', () {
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

// // ========================================
// // 5. INTEGRATION TEST
// // test/integration/login_integration_test.dart
// // ========================================

// void main() {
//   group('Login Flow - Integration Test (White Box)', () {
//     late AuthController controller;
//     late Login loginUseCase;
//     late ApiAuthRepository repository;
//     late MockAuthApi mockAuthApi;
//     late MockStorage mockStorage;

//     setUp(() {
//       mockAuthApi = MockAuthApi();
//       mockStorage = MockStorage();
//       repository = ApiAuthRepository(mockAuthApi);
//       loginUseCase = Login(repository);
//       controller = AuthController(
//         loginUseCase: loginUseCase,
//         storage: mockStorage,
//       );
//     });

//     test('harus mengalir dari controller -> usecase -> repository -> api dengan benar', () async {
//       // Arrange
//       final responseModel = AuthModel(
//         username: 'testuser',
//         email: 'test@example.com',
//         token: 'fake-token-123',
//         status: 'LOGIN SUCCESS',
//         message: 'Login berhasil',
//       );

//       when(() => mockAuthApi.login(any()))
//           .thenAnswer((_) async => responseModel);
//       when(() => mockStorage.saveToken(any())).thenAnswer((_) async => {});
//       when(() => mockStorage.setLoggedIn(any())).thenAnswer((_) async => {});

//       // Act
//       await controller.login('test@example.com', 'password123');

//       // Assert - White Box: Validasi end-to-end flow
//       verify(() => mockAuthApi.login(any())).called(1);
//       verify(() => mockStorage.saveToken('fake-token-123')).called(1);
//       verify(() => mockStorage.setLoggedIn(true)).called(1);
//       expect(controller.isLoggedIn.value, true);
//       expect(controller.isLoading.value, false);
//     });

//     test('harus propagate error dari API layer ke presentation layer', () async {
//       // Arrange
//       when(() => mockAuthApi.login(any()))
//           .thenThrow(ApiFailure('Network error', statusCode: 500));

//       // Act
//       await controller.login('test@example.com', 'password123');

//       // Assert - White Box: Validasi error propagation path
//       expect(controller.errorMessage.value, equals('Network error'));
//       expect(controller.isLoading.value, false);
//       verifyNever(() => mockStorage.saveToken(any()));
//     });
//   });
// }