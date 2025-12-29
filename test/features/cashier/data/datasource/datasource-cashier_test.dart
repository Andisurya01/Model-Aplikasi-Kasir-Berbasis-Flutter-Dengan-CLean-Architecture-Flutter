// import 'package:dio/dio.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/core/constant/crucial.dart';
// import 'package:project_skripsi/core/utils/api_failure.dart';
// import 'package:project_skripsi/features/cashier/data/datasources/transaction_api.dart';
// import 'package:project_skripsi/features/cashier/data/models/transaction_model.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';

// class MockDio extends Mock implements Dio {}

// void main() {
//   late TransactionApi transactionApi;
//   late MockDio mockDio;

//   setUp(() {
//     mockDio = MockDio();
//     transactionApi = TransactionApi(mockDio);

//     // ✅ Setup token untuk testing
//     AppCrucial.token = 'fake-token-123';
//   });

//   tearDown(() {
//     // ✅ Reset token setelah test
//     AppCrucial.token = '';
//   });

//   group('TransactionApi - createCashTransaction - White Box Testing', () {
//     final testModel = TransactionModel(
//       paymentType: 'CASH',
//       discount: 0,
//       amountPaid: 50000,
//       items: [
//         TransactionItem(
//           productId: 'prod-1',
//           productName: 'Kopi',
//           price: 15000,
//           quantity: 2,
//         ),
//       ],
//     );

//     final expectedRequestData = {
//       'paymentType': 'CASH',
//       'discount': 0,
//       'amountPaid': 50000,
//       'items': [
//         {
//           'productId': 'prod-1',
//           'productName': 'Kopi',
//           'price': 15000,
//           'quantity': 2,
//         },
//       ],
//     };

//     test('harus call POST /transactions/cash dengan URL yang benar', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-123',
//         'paymentType': 'CASH',
//         'discount': 0,
//         'amountPaid': 50000,
//         'total': 30000,
//         'items': [
//           {
//             'productId': 'prod-1',
//             'productName': 'Kopi',
//             'price': 15000,
//             'quantity': 2,
//           },
//         ],
//       };

//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 201,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       await transactionApi.createCashTransaction(testModel);

//       // Assert - White Box: Validasi URL yang dipanggil
//       verify(
//         () => mockDio.post(
//           '/transactions/cash',
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).called(1);
//     });

//     test('harus mengirim data transaksi yang EXACT', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-123',
//         'paymentType': 'CASH',
//         'total': 30000,
//       };

//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 201,
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       await transactionApi.createCashTransaction(testModel);

//       // Assert - White Box: Validasi data yang dikirim
//       final captured =
//           verify(
//             () => mockDio.post(
//               any(),
//               data: captureAny(named: 'data'),
//               options: any(named: 'options'),
//             ),
//           ).captured;

//       final sentData = captured.first as Map<String, dynamic>;

//       // ✅ Validasi struktur data
//       expect(sentData['paymentType'], equals('CASH'));
//       expect(sentData['discount'], equals(0));
//       expect(sentData['amountPaid'], equals(50000));
//       expect(sentData['items'], isA<List>());
//       expect(sentData['items'].length, equals(1));

//       // ✅ Validasi item details
//       final item = sentData['items'][0];
//       expect(item['productId'], equals('prod-1'));
//       expect(item['productName'], equals('Kopi'));
//       expect(item['price'], equals(15000));
//       expect(item['quantity'], equals(2));
//     });

//     test(
//       'harus include Authorization header dengan token dari AppCrucial',
//       () async {
//         // Arrange
//         final responseData = {
//           'id': 'trx-123',
//           'paymentType': 'CASH',
//           'total': 30000,
//         };

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 201,
//             requestOptions: RequestOptions(path: '/transactions/cash'),
//           ),
//         );

//         // Act
//         await transactionApi.createCashTransaction(testModel);

//         // Assert - White Box: Validasi headers
//         final captured =
//             verify(
//               () => mockDio.post(
//                 any(),
//                 data: any(named: 'data'),
//                 options: captureAny(named: 'options'),
//               ),
//             ).captured;

//         final options = captured.first as Options;

//         // ✅ Validasi Authorization header menggunakan token dari AppCrucial
//         expect(
//           options.headers?['Authorization'],
//           equals('Bearer fake-token-123'),
//         );
//         expect(options.headers?['Content-Type'], equals('application/json'));
//       },
//     );

//     test(
//       'harus parse response menjadi TransactionModel dengan benar',
//       () async {
//         // Arrange
//         final responseData = {
//           'id': 'trx-123',
//           'paymentType': 'CASH',
//           'discount': 0,
//           'amountPaid': 50000,
//           'total': 30000,
//           'items': [
//             {
//               'productId': 'prod-1',
//               'productName': 'Kopi',
//               'price': 15000,
//               'quantity': 2,
//             },
//           ],
//         };

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 201,
//             requestOptions: RequestOptions(path: '/transactions/cash'),
//           ),
//         );

//         // Act
//         final result = await transactionApi.createCashTransaction(testModel);

//         // Assert - White Box: Validasi parsing response
//         expect(result.id, equals('trx-123'));
//         expect(result.paymentType, equals('CASH'));
//         expect(result.amountPaid, equals(50000));
//         expect(result.items.length, equals(1));
//         expect(result.items[0].productId, equals('prod-1'));
//       },
//     );

//     test('harus handle status code 200 dengan benar', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-456',
//         'paymentType': 'CASH',
//         'total': 30000,
//       };

//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200, // ✅ Test conditional branch: status 200
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       final result = await transactionApi.createCashTransaction(testModel);

//       // Assert - White Box: Validasi handling status 200
//       expect(result.id, equals('trx-456'));
//     });

//     test('harus handle status code 201 dengan benar', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-789',
//         'paymentType': 'CASH',
//         'total': 30000,
//       };

//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 201, // ✅ Test conditional branch: status 201
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act
//       final result = await transactionApi.createCashTransaction(testModel);

//       // Assert - White Box: Validasi handling status 201
//       expect(result.id, equals('trx-789'));
//     });

//     test('harus throw ApiFailure saat status code selain 200/201', () async {
//       // Arrange
//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: {'error': 'Bad Request'},
//           statusCode: 400, // ✅ Test error path
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//         ),
//       );

//       // Act & Assert - White Box: Validasi error handling untuk status non-200/201
//       expect(
//         () => transactionApi.createCashTransaction(testModel),
//         throwsA(
//           predicate(
//             (e) =>
//                 e is ApiFailure &&
//                 e.message == 'Failed to create cash transaction',
//           ),
//         ),
//       );
//     });

//     test(
//       'harus throw ApiFailure dengan error message dari response saat DioException',
//       () async {
//         // Arrange
//         final dioError = DioException(
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//           response: Response(
//             data: {'error': 'Stok tidak mencukupi'},
//             statusCode: 400,
//             requestOptions: RequestOptions(path: '/transactions/cash'),
//           ),
//         );

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenThrow(dioError);

//         // Act & Assert - White Box: Validasi error handling path 1 (DioException dengan error field)
//         expect(
//           () => transactionApi.createCashTransaction(testModel),
//           throwsA(
//             predicate(
//               (e) =>
//                   e is ApiFailure &&
//                   e.message == 'Stok tidak mencukupi' &&
//                   e.statusCode == 400,
//             ),
//           ),
//         );
//       },
//     );

//     test(
//       'harus throw ApiFailure dengan DioException message jika error field tidak ada',
//       () async {
//         // Arrange
//         final dioError = DioException(
//           requestOptions: RequestOptions(path: '/transactions/cash'),
//           message: 'Connection timeout',
//           response: Response(
//             data: {'message': 'Some other error'},
//             statusCode: 500,
//             requestOptions: RequestOptions(path: '/transactions/cash'),
//           ),
//         );

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenThrow(dioError);

//         // Act & Assert - White Box: Validasi error handling path 2 (DioException tanpa error field)
//         expect(
//           () => transactionApi.createCashTransaction(testModel),
//           throwsA(
//             predicate(
//               (e) =>
//                   e is ApiFailure &&
//                   e.message == 'Connection timeout' &&
//                   e.statusCode == 500,
//             ),
//           ),
//         );
//       },
//     );

//     test('harus throw ApiFailure generic saat general exception', () async {
//       // Arrange
//       when(
//         () => mockDio.post(
//           any(),
//           data: any(named: 'data'),
//           options: any(named: 'options'),
//         ),
//       ).thenThrow(Exception('Unknown error'));

//       // Act & Assert - White Box: Validasi error handling path 3 (general exception)
//       expect(
//         () => transactionApi.createCashTransaction(testModel),
//         throwsA(
//           predicate(
//             (e) => e is ApiFailure && e.message == 'Gagal terhubung ke server',
//           ),
//         ),
//       );
//     });
//   });

//   group(
//     'TransactionApi - createTransaction (Midtrans) - White Box Testing',
//     () {
//       final testModel = TransactionModel(
//         paymentType: 'MIDTRANS',
//         discount: 0,
//         items: [
//           TransactionItem(
//             productId: 'prod-1',
//             productName: 'Kopi',
//             price: 15000,
//             quantity: 2,
//           ),
//         ],
//       );

//       test(
//         'harus call POST /transactions/midtrans dengan URL yang benar',
//         () async {
//           // Arrange
//           final responseData = {
//             'transaction': {
//               'id': 'trx-123',
//               'paymentType': 'MIDTRANS',
//               'total': 30000,
//             },
//             'redirect_url': 'https://midtrans.com/payment/xyz',
//           };

//           when(
//             () => mockDio.post(
//               any(),
//               data: any(named: 'data'),
//               options: any(named: 'options'),
//             ),
//           ).thenAnswer(
//             (_) async => Response(
//               data: responseData,
//               statusCode: 201,
//               requestOptions: RequestOptions(path: '/transactions/midtrans'),
//             ),
//           );

//           // Act
//           await transactionApi.createTransaction(testModel);

//           // Assert - White Box: Validasi URL endpoint
//           verify(
//             () => mockDio.post(
//               '/transactions/midtrans',
//               data: any(named: 'data'),
//               options: any(named: 'options'),
//             ),
//           ).called(1);
//         },
//       );

//       test('harus mengirim data transaksi Midtrans yang benar', () async {
//         // Arrange
//         final responseData = {
//           'transaction': {
//             'id': 'trx-123',
//             'paymentType': 'MIDTRANS',
//             'total': 30000,
//           },
//           'redirect_url': 'https://midtrans.com/payment/xyz',
//         };

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 201,
//             requestOptions: RequestOptions(path: '/transactions/midtrans'),
//           ),
//         );

//         // Act
//         await transactionApi.createTransaction(testModel);

//         // Assert - White Box: Validasi data yang dikirim
//         final captured =
//             verify(
//               () => mockDio.post(
//                 any(),
//                 data: captureAny(named: 'data'),
//                 options: any(named: 'options'),
//               ),
//             ).captured;

//         final sentData = captured.first as Map<String, dynamic>;
//         expect(sentData['paymentType'], equals('MIDTRANS'));
//         expect(sentData['discount'], equals(0));
//         expect(sentData['items'].length, equals(1));
//       });

//       test('harus include Authorization header dengan token', () async {
//         // Arrange
//         final responseData = {
//           'transaction': {
//             'id': 'trx-123',
//             'paymentType': 'MIDTRANS',
//             'total': 30000,
//           },
//           'redirect_url': 'https://midtrans.com/payment/xyz',
//         };

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 201,
//             requestOptions: RequestOptions(path: '/transactions/midtrans'),
//           ),
//         );

//         // Act
//         await transactionApi.createTransaction(testModel);

//         // Assert - White Box: Validasi headers
//         final captured =
//             verify(
//               () => mockDio.post(
//                 any(),
//                 data: any(named: 'data'),
//                 options: captureAny(named: 'options'),
//               ),
//             ).captured;

//         final options = captured.first as Options;
//         expect(
//           options.headers?['Authorization'],
//           equals('Bearer fake-token-123'),
//         );
//         expect(options.headers?['Content-Type'], equals('application/json'));
//       });

//       test('harus extract redirect_url dari root response', () async {
//         // Arrange
//         final responseData = {
//           'transaction': {
//             'id': 'trx-123',
//             'paymentType': 'MIDTRANS',
//             'total': 30000,
//           },
//           'redirect_url': 'https://midtrans.com/payment/xyz',
//         };

//         when(
//           () => mockDio.post(
//             any(),
//             data: any(named: 'data'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 201,
//             requestOptions: RequestOptions(path: '/transactions/midtrans'),
//           ),
//         );

//         // Act
//         final result = await transactionApi.createTransaction(testModel);

//         // Assert - White Box: Validasi data extraction logic
//         expect(result.payment, isNotNull);
//         expect(
//           result.payment?.redirectUrl,
//           equals('https://midtrans.com/payment/xyz'),
//         );
//       });

//       test(
//         'harus return transaction tanpa modifikasi jika redirect_url tidak ada',
//         () async {
//           // Arrange - Response tanpa redirect_url
//           final responseData = {
//             'transaction': {
//               'id': 'trx-123',
//               'paymentType': 'MIDTRANS',
//               'total': 30000,
//             },
//             // ✅ Tidak ada redirect_url di root
//           };

//           when(
//             () => mockDio.post(
//               any(),
//               data: any(named: 'data'),
//               options: any(named: 'options'),
//             ),
//           ).thenAnswer(
//             (_) async => Response(
//               data: responseData,
//               statusCode: 201,
//               requestOptions: RequestOptions(path: '/transactions/midtrans'),
//             ),
//           );

//           // Act
//           final result = await transactionApi.createTransaction(testModel);

//           // Assert - White Box: Validasi conditional branch (no redirect_url)
//           expect(result.id, equals('trx-123'));
//           expect(result.paymentType, equals('MIDTRANS'));
//         },
//       );

//       test(
//         'harus merge redirect_url ke payment jika payment sudah ada',
//         () async {
//           // Arrange - Transaction dengan payment yang sudah ada
//           final responseData = {
//             'transaction': {
//               'id': 'trx-123',
//               'paymentType': 'MIDTRANS',
//               'total': 30000,
//               'payment': {'transactionId': 'trx-123', 'status': 'PENDING'},
//             },
//             'redirect_url': 'https://midtrans.com/payment/xyz',
//           };

//           when(
//             () => mockDio.post(
//               any(),
//               data: any(named: 'data'),
//               options: any(named: 'options'),
//             ),
//           ).thenAnswer(
//             (_) async => Response(
//               data: responseData,
//               statusCode: 201,
//               requestOptions: RequestOptions(path: '/transactions/midtrans'),
//             ),
//           );

//           // Act
//           final result = await transactionApi.createTransaction(testModel);

//           // Assert - White Box: Validasi merge logic (payment exist)
//           expect(result.payment, isNotNull);
//           expect(
//             result.payment?.redirectUrl,
//             equals('https://midtrans.com/payment/xyz'),
//           );
//         },
//       );
//     },
//   );

//   group('TransactionApi - getTransactionById - White Box Testing', () {
//     test('harus call GET /transactions/:id dengan id yang benar', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-123',
//         'paymentType': 'CASH',
//         'total': 30000,
//       };

//       when(() => mockDio.get(any())).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/trx-123'),
//         ),
//       );

//       // Act
//       final result = await transactionApi.getTransactionById('trx-123');
//       print(result);
//       // Assert - White Box: Validasi path parameter
//       verify(() => mockDio.get('/transactions/trx-123')).called(1);
//       expect(result.id, equals("trx-123"));
//     });

//     test('harus parse response menjadi TransactionModel', () async {
//       // Arrange
//       final responseData = {
//         'id': 'trx-123',
//         'paymentType': 'CASH',
//         'total': 30000,
//         'items': [
//           {
//             'productId': 'prod-1',
//             'productName': 'Kopi',
//             'price': 15000,
//             'quantity': 2,
//           },
//         ],
//       };

//       when(() => mockDio.get(any())).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/trx-123'),
//         ),
//       );

//       // Act
//       final result = await transactionApi.getTransactionById('trx-123');

//       // Assert - White Box: Validasi parsing
//       expect(result.id, equals('trx-123'));
//       expect(result.paymentType, equals('CASH'));
//       expect(result.items.length, equals(1));
//     });
//   });

//   group('TransactionApi - getPendingTransaction - White Box Testing', () {
//     test(
//       'harus call GET /transactions/status/pending dengan query params yang benar',
//       () async {
//         // Arrange
//         final responseData = {
//           'data': [
//             {'id': 'trx-1', 'paymentType': 'MIDTRANS', 'status': 'PENDING'},
//             {'id': 'trx-2', 'paymentType': 'MIDTRANS', 'status': 'PENDING'},
//           ],
//         };

//         when(
//           () => mockDio.get(
//             any(),
//             queryParameters: any(named: 'queryParameters'),
//             options: any(named: 'options'),
//           ),
//         ).thenAnswer(
//           (_) async => Response(
//             data: responseData,
//             statusCode: 200,
//             requestOptions: RequestOptions(
//               path: '/transactions/status/pending',
//             ),
//           ),
//         );

//         // Act
//         await transactionApi.getPendingTransaction(
//           '2024-01-01',
//           '2024-01-31',
//           10,
//           0,
//         );

//         // Assert - White Box: Validasi query parameters
//         final captured =
//             verify(
//               () => mockDio.get(
//                 any(),
//                 queryParameters: captureAny(named: 'queryParameters'),
//                 options: any(named: 'options'),
//               ),
//             ).captured;

//         final queryParams = captured.first as Map<String, dynamic>;
//         expect(queryParams['startDate'], equals('2024-01-01'));
//         expect(queryParams['endDate'], equals('2024-01-31'));
//         expect(queryParams['limit'], equals(10));
//         expect(queryParams['skip'], equals(0));
//       },
//     );

//     test('harus skip startDate dan endDate jika null', () async {
//       // Arrange
//       final responseData = {'data': []};

//       when(
//         () => mockDio.get(
//           any(),
//           queryParameters: any(named: 'queryParameters'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       await transactionApi.getPendingTransaction(null, null, 5, 0);

//       // Assert - White Box: Validasi conditional query params
//       final captured =
//           verify(
//             () => mockDio.get(
//               any(),
//               queryParameters: captureAny(named: 'queryParameters'),
//               options: any(named: 'options'),
//             ),
//           ).captured;

//       final queryParams = captured.first as Map<String, dynamic>;
//       expect(queryParams.containsKey('startDate'), isFalse);
//       expect(queryParams.containsKey('endDate'), isFalse);
//       expect(queryParams['limit'], equals(5));
//       expect(queryParams['skip'], equals(0));
//     });

//     test('harus include Authorization header', () async {
//       // Arrange
//       final responseData = {'data': []};

//       when(
//         () => mockDio.get(
//           any(),
//           queryParameters: any(named: 'queryParameters'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       await transactionApi.getPendingTransaction(null, null, 5, 0);

//       // Assert - White Box: Validasi headers
//       final captured =
//           verify(
//             () => mockDio.get(
//               any(),
//               queryParameters: any(named: 'queryParameters'),
//               options: captureAny(named: 'options'),
//             ),
//           ).captured;

//       final options = captured.first as Options;
//       expect(
//         options.headers?['Authorization'],
//         equals('Bearer fake-token-123'),
//       );
//     });

//     test('harus return list dari response.data["data"]', () async {
//       // Arrange
//       final responseData = {
//         'data': [
//           {'id': 'trx-1', 'paymentType': 'MIDTRANS', 'status': 'PENDING'},
//         ],
//       };

//       when(
//         () => mockDio.get(
//           any(),
//           queryParameters: any(named: 'queryParameters'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: responseData,
//           statusCode: 200,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act
//       final result = await transactionApi.getPendingTransaction(
//         null,
//         null,
//         5,
//         0,
//       );

//       // Assert - White Box: Validasi data extraction
//       expect(result, isA<List>());
//       expect(result.length, equals(1));
//     });

//     test('harus throw ApiFailure saat status code bukan 200', () async {
//       // Arrange
//       when(
//         () => mockDio.get(
//           any(),
//           queryParameters: any(named: 'queryParameters'),
//           options: any(named: 'options'),
//         ),
//       ).thenAnswer(
//         (_) async => Response(
//           data: {'error': 'Bad Request'},
//           statusCode: 400,
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//         ),
//       );

//       // Act & Assert - White Box: Validasi error path
//       expect(
//         () => transactionApi.getPendingTransaction(null, null, 5, 0),
//         throwsA(
//           predicate(
//             (e) =>
//                 e is ApiFailure &&
//                 e.message == 'Failed to load pending transactions',
//           ),
//         ),
//       );
//     });

//     test(
//       'harus throw ApiFailure dengan message dari response saat DioException',
//       () async {
//         // Arrange
//         final dioError = DioException(
//           requestOptions: RequestOptions(path: '/transactions/status/pending'),
//           response: Response(
//             data: {'message': 'Unauthorized'},
//             statusCode: 401,
//             requestOptions: RequestOptions(
//               path: '/transactions/status/pending',
//             ),
//           ),
//         );

//         when(
//           () => mockDio.get(
//             any(),
//             queryParameters: any(named: 'queryParameters'),
//             options: any(named: 'options'),
//           ),
//         ).thenThrow(dioError);

//         // Act & Assert - White Box: Validasi error handling
//         expect(
//           () => transactionApi.getPendingTransaction(null, null, 5, 0),
//           throwsA(
//             predicate(
//               (e) =>
//                   e is ApiFailure &&
//                   e.message == 'Unauthorized' &&
//                   e.statusCode == 401,
//             ),
//           ),
//         );
//       },
//     );

//     test('harus throw ApiFailure generic saat general exception', () async {
//       // Arrange
//       when(
//         () => mockDio.get(
//           any(),
//           queryParameters: any(named: 'queryParameters'),
//           options: any(named: 'options'),
//         ),
//       ).thenThrow(Exception('Unknown error'));

//       // Act & Assert - White Box: Validasi error handling path 2
//       expect(
//         () => transactionApi.getPendingTransaction(null, null, 5, 0),
//         throwsA(
//           predicate(
//             (e) => e is ApiFailure && e.message == 'Gagal terhubung ke server',
//           ),
//         ),
//       );
//     });
//   });
// }
