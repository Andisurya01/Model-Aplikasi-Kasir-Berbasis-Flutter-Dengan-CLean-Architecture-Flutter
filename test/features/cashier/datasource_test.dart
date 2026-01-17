// import 'package:dio/dio.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/core/services/local_storage_service.dart';
// import 'package:project_skripsi/core/utils/api_failure.dart';
// import 'package:project_skripsi/features/cashier/data/datasources/transaction_api.dart';
// import 'package:project_skripsi/features/cashier/data/models/transaction_model.dart';

// // Mock classes
// class MockDio extends Mock implements Dio {}
// class MockLocalStorageService extends Mock implements LocalStorageService {}
// class FakeRequestOptions extends Fake implements RequestOptions {}

// void main() {
//   late TransactionApi dataSource;
//   late MockDio mockDio;
//   late MockLocalStorageService mockLocalStorage;

//   setUpAll(() {
//     registerFallbackValue(FakeRequestOptions());
//   });

//   setUp(() {
//     mockDio = MockDio();
//     mockLocalStorage = MockLocalStorageService();
//     dataSource = TransactionApi(mockDio, mockLocalStorage);
//   });

//   group('TransactionApi - _requireToken - White Box Testing', () {
    
//     test('harus return token ketika token tersedia', () {
//       // Arrange
//       const token = 'valid_token_123';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       // Act & Assert - White Box: Validasi if branch (token != null && !isEmpty)
//       expect(() => dataSource.createTransaction(TransactionModel(
//         items: 
//       )), returnsNormally);
//     });

//     test('harus throw ApiFailure ketika token null', () {
//       // Arrange
//       when(() => mockLocalStorage.getToken()).thenReturn(null);

//       // Act & Assert - White Box: Validasi if branch (token == null)
//       expect(
//         () => dataSource.createTransaction(TransactionModel()),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           contains('Token tidak ditemukan'),
//         )),
//       );
//     });

//     test('harus throw ApiFailure ketika token empty', () {
//       // Arrange
//       when(() => mockLocalStorage.getToken()).thenReturn('');

//       // Act & Assert - White Box: Validasi if branch (token.isEmpty)
//       expect(
//         () => dataSource.createTransaction(TransactionModel()),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           contains('Token tidak ditemukan'),
//         )),
//       );
//     });
//   });

//   group('TransactionApi - createTransaction - White Box Testing', () {
    
//     test('harus call dio.post dengan endpoint dan headers yang benar', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(
//         paymentType: 'MIDTRANS',
//         items: [],
//       );

//       final responseData = {
//         'transaction': {
//           'id': '123',
//           'payment_type': 'MIDTRANS',
//         },
//       };

//       when(() => mockDio.post(
//         '/transactions/midtrans',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/midtrans'),
//         ),
//       );

//       // Act
//       await dataSource.createTransaction(mockTransaction);

//       // Assert - White Box: Validasi header Authorization
//       final captured = verify(() => mockDio.post(
//         '/transactions/midtrans',
//         data: any(named: 'data'),
//         options: captureAny(named: 'options'),
//       )).captured.single as Options;

//       expect(captured.headers?['Authorization'], equals('Bearer $token'));
//       expect(captured.headers?['Content-Type'], equals('application/json'));
//     });

//     test('harus merge redirect_url dari root response ke payment', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'MIDTRANS');

//       final responseData = {
//         'transaction': {
//           'id': '123',
//           'payment_type': 'MIDTRANS',
//         },
//         'redirect_url': 'https://payment.com/redirect',
//       };

//       when(() => mockDio.post(
//         any(),
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/midtrans'),
//         ),
//       );

//       // Act
//       final result = await dataSource.createTransaction(mockTransaction);

//       // Assert - White Box: Validasi if (redirectUrlFromRoot != null)
//       expect(result.payment?.redirectUrl, equals('https://payment.com/redirect'));
//     });

//     test('harus return transaction tanpa merge ketika redirect_url null', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'MIDTRANS');

//       final responseData = {
//         'transaction': {
//           'id': '123',
//           'payment_type': 'MIDTRANS',
//         },
//       };

//       when(() => mockDio.post(
//         any(),
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/midtrans'),
//         ),
//       );

//       // Act
//       final result = await dataSource.createTransaction(mockTransaction);

//       // Assert - White Box: Validasi else branch (no redirect_url)
//       expect(result, isA<TransactionModel>());
//     });
//   });

//   group('TransactionApi - createCashTransaction - White Box Testing', () {
    
//     test('harus return transaction ketika status 200', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       final responseData = {
//         'id': '123',
//         'payment_type': 'CASH',
//       };

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       final result = await dataSource.createCashTransaction(mockTransaction);

//       // Assert - White Box: Validasi if branch (statusCode == 200)
//       expect(result, isA<TransactionModel>());
//       expect(result.id, equals('123'));
//     });

//     test('harus return transaction ketika status 201', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       final responseData = {
//         'id': '123',
//         'payment_type': 'CASH',
//       };

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 201,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       final result = await dataSource.createCashTransaction(mockTransaction);

//       // Assert - White Box: Validasi if branch (statusCode == 201)
//       expect(result, isA<TransactionModel>());
//     });

//     test('harus throw ApiFailure ketika status bukan 200/201', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: {'message': 'Invalid data'},
//           statusCode: 400,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act & Assert - White Box: Validasi else branch
//       expect(
//         () => dataSource.createCashTransaction(mockTransaction),
//         throwsA(isA<ApiFailure>()),
//       );
//     });

//     test('harus throw ApiFailure dengan error message dari response', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       final dioError = DioException(
//         requestOptions: RequestOptions(path: '/transactions/cash'),
//         response: Response(
//           data: {'error': 'Insufficient stock'},
//           statusCode: 400,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenThrow(dioError);

//       // Act & Assert - White Box: Validasi DioException catch dengan data['error']
//       expect(
//         () => dataSource.createCashTransaction(mockTransaction),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           'Insufficient stock',
//         )),
//       );
//     });

//     test('harus throw ApiFailure dengan dio message ketika error tanpa data', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       final dioError = DioException(
//         requestOptions: RequestOptions(path: '/transactions/cash'),
//         message: 'Network timeout',
//       );

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenThrow(dioError);

//       // Act & Assert - White Box: Validasi else if (e.message != null)
//       expect(
//         () => dataSource.createCashTransaction(mockTransaction),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           'Network timeout',
//         )),
//       );
//     });

//     test('harus throw ApiFailure dengan pesan default ketika generic exception', () async {
//       // Arrange
//       const token = 'valid_token';
//       when(() => mockLocalStorage.getToken()).thenReturn(token);
      
//       final mockTransaction = TransactionModel(paymentType: 'CASH');

//       when(() => mockDio.post(
//         '/transactions/cash',
//         data: any(named: 'data'),
//         options: any(named: 'options'),
//       )).thenThrow(Exception('Unknown error'));

//       // Act & Assert - White Box: Validasi generic catch block
//       expect(
//         () => dataSource.createCashTransaction(mockTransaction),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           'Gagal terhubung ke server',
//         )),
//       );
//     });
//   });

//   group('TransactionApi - getTransactionById - White Box Testing', () {
    
//     test('harus call dio.get dengan endpoint yang benar', () async {
//       // Arrange
//       const transactionId = '123';
//       final responseData = {
//         'id': transactionId,
//         'payment_type': 'MIDTRANS',
//       };

//       when(() => mockDio.get('/transactions/$transactionId')).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/$transactionId'),
//         ),
//       );

//       // Act
//       await dataSource.getTransactionById(transactionId);

//       // Assert - White Box: Validasi endpoint dengan ID
//       verify(() => mockDio.get('/transactions/$transactionId')).called(1);
//     });

//     test('harus return TransactionModel dari response', () async {
//       // Arrange
//       const transactionId = '123';
//       final responseData = {
//         'id': transactionId,
//         'payment_type': 'MIDTRANS',
//       };

//       when(() => mockDio.get('/transactions/$transactionId')).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/$transactionId'),
//         ),
//       );

//       // Act
//       final result = await dataSource.getTransactionById(transactionId);

//       // Assert - White Box: Validasi parsing response
//       expect(result, isA<TransactionModel>());
//       expect(result.id, equals(transactionId));
//     });
//   });

//   group('TransactionApi - getPendingTransaction - White Box Testing', () {
    
//     test('harus call dio.get dengan query parameters yang benar', () async {
//       // Arrange
//       const token = 'valid_token';
//       const startDate = '2024-01-01';
//       const endDate = '2024-12-31';
//       const limit = 10;
//       const skip = 0;

//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       final responseData = {
//         'data': [
//           {'id': '1', 'status': 'pending'},
//           {'id': '2', 'status': 'pending'},
//         ],
//       };

//       when(() => mockDio.get(
//         '/transactions/status/pending',
//         queryParameters: any(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       await dataSource.getPendingTransaction(startDate, endDate, limit, skip);

//       // Assert - White Box: Validasi query parameters
//       final captured = verify(() => mockDio.get(
//         '/transactions/status/pending',
//         queryParameters: captureAny(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).captured.single as Map<String, dynamic>;

//       expect(captured['startDate'], equals(startDate));
//       expect(captured['endDate'], equals(endDate));
//       expect(captured['limit'], equals(limit));
//       expect(captured['skip'], equals(skip));
//     });

//     test('harus skip startDate di query params ketika null', () async {
//       // Arrange
//       const token = 'valid_token';
//       const limit = 10;
//       const skip = 0;

//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       final responseData = {'data': []};

//       when(() => mockDio.get(
//         '/transactions/status/pending',
//         queryParameters: any(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       await dataSource.getPendingTransaction(null, null, limit, skip);

//       // Assert - White Box: Validasi conditional if (startDate != null)
//       final captured = verify(() => mockDio.get(
//         '/transactions/status/pending',
//         queryParameters: captureAny(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).captured.single as Map<String, dynamic>;

//       expect(captured.containsKey('startDate'), isFalse);
//       expect(captured.containsKey('endDate'), isFalse);
//     });

//     test('harus return data ketika status 200', () async {
//       // Arrange
//       const token = 'valid_token';

//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       final responseData = {
//         'data': [
//           {'id': '1', 'status': 'pending'},
//         ],
//       };

//       when(() => mockDio.get(
//         any(),
//         queryParameters: any(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       final result = await dataSource.getPendingTransaction(null, null, 10, 0);

//       // Assert - White Box: Validasi if branch (statusCode == 200)
//       expect(result, equals(responseData['data']));
//       expect(result.length, equals(1));
//     });

//     test('harus throw ApiFailure ketika status bukan 200', () async {
//       // Arrange
//       const token = 'valid_token';

//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       when(() => mockDio.get(
//         any(),
//         queryParameters: any(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).thenAnswer(
//         (_) async => Response(
//           data: {'message': 'Unauthorized'},
//           statusCode: 401,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act & Assert - White Box: Validasi else branch
//       expect(
//         () => dataSource.getPendingTransaction(null, null, 10, 0),
//         throwsA(isA<ApiFailure>()),
//       );
//     });

//     test('harus throw ApiFailure dengan message dari response ketika DioException', () async {
//       // Arrange
//       const token = 'valid_token';

//       when(() => mockLocalStorage.getToken()).thenReturn(token);

//       final dioError = DioException(
//         requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         response: Response(
//           data: {'message': 'Server error'},
//           statusCode: 500,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       when(() => mockDio.get(
//         any(),
//         queryParameters: any(named: 'queryParameters'),
//         options: any(named: 'options'),
//       )).thenThrow(dioError);

//       // Act & Assert - White Box: Validasi DioException catch
//       expect(
//         () => dataSource.getPendingTransaction(null, null, 10, 0),
//         throwsA(isA<ApiFailure>().having(
//           (e) => e.message,
//           'message',
//           'Server error',
//         )),
//       );
//     });
//   });
// }