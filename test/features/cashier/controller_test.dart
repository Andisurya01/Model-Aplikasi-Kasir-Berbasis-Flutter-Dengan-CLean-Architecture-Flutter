// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/core/utils/api_failure.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/create_cash_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/create_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_pending_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
// import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';

// // Mock classes
// class MockCreateTransaction extends Mock implements CreateTransaction {}
// class MockCreateCashTransaction extends Mock implements CreateCashTransaction {}
// class MockGetTransactionById extends Mock implements GetTransactionById {}
// class MockGetPendingTransaction extends Mock implements GetPendingTransaction {}
// class FakeTransaction extends Fake implements Transaction {}

// void main() {
//   late TransactionController controller;
//   late MockCreateTransaction mockCreateTransaction;
//   late MockCreateCashTransaction mockCreateCashTransaction;
//   late MockGetTransactionById mockGetTransactionById;
//   late MockGetPendingTransaction mockGetPendingTransaction;

//   setUpAll(() {
//     registerFallbackValue(FakeTransaction());
//   });

//   setUp(() {
//     mockCreateTransaction = MockCreateTransaction();
//     mockCreateCashTransaction = MockCreateCashTransaction();
//     mockGetTransactionById = MockGetTransactionById();
//     mockGetPendingTransaction = MockGetPendingTransaction();

//     Get.testMode = true;

//     // Mock initial calls
//     when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//         .thenAnswer((_) async => []);

//     controller = TransactionController(
//       mockCreateTransaction,
//       mockGetTransactionById,
//       mockGetPendingTransaction,
//       mockCreateCashTransaction,
//     );
//   });

//   tearDown(() {
//     Get.reset();
//   });

//   group('TransactionController - addToCart - White Box Testing', () {
    
//     test('harus tambah quantity ketika product sudah ada di cart', () {
//       // Arrange
//       final existingItem = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 2,
//       );
//       controller.cartItems.add(existingItem);

//       final newItem = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 3,
//       );

//       // Act
//       controller.addToCart(newItem);

//       // Assert - White Box: Validasi if branch (index != -1)
//       expect(controller.cartItems.length, equals(1));
//       expect(controller.cartItems[0].quantity, equals(5)); // 2 + 3
//     });

//     test('harus add item baru ketika product belum ada di cart', () {
//       // Arrange
//       final newItem = TransactionItem(
//         productId: 'p2',
//         productName: 'Product 2',
//         price: 15000,
//         quantity: 1,
//       );

//       // Act
//       controller.addToCart(newItem);

//       // Assert - White Box: Validasi else branch (index == -1)
//       expect(controller.cartItems.length, equals(1));
//       expect(controller.cartItems[0].productId, equals('p2'));
//       expect(controller.cartItems[0].quantity, equals(1));
//     });
//   });

//   group('TransactionController - decreaseQuantity - White Box Testing', () {
    
//     test('harus kurangi quantity ketika quantity > 1', () {
//       // Arrange
//       final item = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 3,
//       );
//       controller.cartItems.add(item);

//       // Act
//       controller.decreaseQuantity('p1');

//       // Assert - White Box: Validasi if branch (quantity > 1)
//       expect(controller.cartItems.length, equals(1));
//       expect(controller.cartItems[0].quantity, equals(2));
//     });

//     test('harus remove item ketika quantity = 1', () {
//       // Arrange
//       final item = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 1,
//       );
//       controller.cartItems.add(item);

//       // Act
//       controller.decreaseQuantity('p1');

//       // Assert - White Box: Validasi else branch (quantity == 1)
//       expect(controller.cartItems.length, equals(0));
//     });

//     test('harus tidak melakukan apapun ketika product tidak ada', () {
//       // Arrange
//       controller.cartItems.clear();

//       // Act
//       controller.decreaseQuantity('p999');

//       // Assert - White Box: Validasi if branch (index == -1)
//       expect(controller.cartItems.length, equals(0));
//     });
//   });

//   group('TransactionController - increaseQuantity - White Box Testing', () {
    
//     test('harus tambah quantity ketika product ada di cart', () {
//       // Arrange
//       final item = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 2,
//       );
//       controller.cartItems.add(item);

//       // Act
//       controller.increaseQuantity('p1');

//       // Assert - White Box: Validasi if branch (index != -1)
//       expect(controller.cartItems[0].quantity, equals(3));
//     });
//   });

//   group('TransactionController - removeFromCart - White Box Testing', () {
    
//     test('harus remove item dengan productId yang sesuai', () {
//       // Arrange
//       final item1 = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 1,
//       );
//       final item2 = TransactionItem(
//         productId: 'p2',
//         productName: 'Product 2',
//         price: 15000,
//         quantity: 1,
//       );
//       controller.cartItems.addAll([item1, item2]);

//       // Act
//       controller.removeFromCart('p1');

//       // Assert - White Box: Validasi removeWhere logic
//       expect(controller.cartItems.length, equals(1));
//       expect(controller.cartItems[0].productId, equals('p2'));
//     });
//   });

//   group('TransactionController - totalPrice - White Box Testing', () {
    
//     test('harus calculate total price dari semua items', () {
//       // Arrange
//       final item1 = TransactionItem(
//         productId: 'p1',
//         productName: 'Product 1',
//         price: 10000,
//         quantity: 2,
//       );
//       final item2 = TransactionItem(
//         productId: 'p2',
//         productName: 'Product 2',
//         price: 15000,
//         quantity: 3,
//       );
//       controller.cartItems.addAll([item1, item2]);

//       // Act
//       final total = controller.totalPrice;

//       // Assert - White Box: Validasi fold operation
//       expect(total, equals(65000)); // (10000 * 2) + (15000 * 3)
//     });

//     test('harus return 0 ketika cart kosong', () {
//       // Arrange
//       controller.cartItems.clear();

//       // Act
//       final total = controller.totalPrice;

//       // Assert - White Box: Validasi edge case (empty cart)
//       expect(total, equals(0));
//     });
//   });

//   group('TransactionController - clearTransaction - White Box Testing', () {
    
//     test('harus reset semua transaction state', () {
//       // Arrange
//       controller.amountPaid.value = 50000;
//       controller.transactionId.value = 'trx123';
//       controller.transaction.value = Transaction(paymentType: 'CASH');
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 1,
//       ));

//       // Act
//       controller.clearTransaction();

//       // Assert - White Box: Validasi semua state di-reset
//       expect(controller.amountPaid.value, equals(0));
//       expect(controller.transactionId.value, equals(''));
//       expect(controller.transaction.value, isNull);
//       expect(controller.cartItems.length, equals(0));
//     });
//   });

//   group('TransactionController - Pagination - White Box Testing', () {
    
//     test('totalPages harus calculate dengan benar', () {
//       // Arrange
//       controller.itemsPerPage.value = 5;
//       controller.pendingTransactions.assignAll(
//         List.generate(12, (i) => Transaction(id: '$i')),
//       );

//       // Act
//       final pages = controller.totalPages;

//       // Assert - White Box: Validasi formula (length ~/ itemsPerPage) + 1
//       expect(pages, equals(3)); // 12 / 5 = 2.4 -> 2 + 1 = 3
//     });

//     test('hasNextPage harus return true ketika ada halaman berikutnya', () {
//       // Arrange
//       controller.currentPage.value = 1;
//       controller.itemsPerPage.value = 5;
//       controller.pendingTransactions.assignAll(
//         List.generate(10, (i) => Transaction(id: '$i')),
//       );

//       // Act
//       final hasNext = controller.hasNextPage;

//       // Assert - White Box: Validasi conditional (currentPage < totalPages)
//       expect(hasNext, isTrue);
//     });

//     test('hasNextPage harus return false ketika di halaman terakhir', () {
//       // Arrange
//       controller.currentPage.value = 2;
//       controller.itemsPerPage.value = 5;
//       controller.pendingTransactions.assignAll(
//         List.generate(10, (i) => Transaction(id: '$i')),
//       );

//       // Act
//       final hasNext = controller.hasNextPage;

//       // Assert - White Box: Validasi edge case (last page)
//       expect(hasNext, isFalse);
//     });

//     test('hasPrevPage harus return true ketika bukan halaman pertama', () {
//       // Arrange
//       controller.currentPage.value = 2;

//       // Act
//       final hasPrev = controller.hasPrevPage;

//       // Assert - White Box: Validasi conditional (currentPage > 1)
//       expect(hasPrev, isTrue);
//     });

//     test('hasPrevPage harus return false ketika di halaman pertama', () {
//       // Arrange
//       controller.currentPage.value = 1;

//       // Act
//       final hasPrev = controller.hasPrevPage;

//       // Assert - White Box: Validasi edge case (first page)
//       expect(hasPrev, isFalse);
//     });
//   });

//   group('TransactionController - nextPage - White Box Testing', () {
    
//     test('harus increment currentPage ketika hasNextPage true', () async {
//       // Arrange
//       controller.currentPage.value = 1;
//       controller.itemsPerPage.value = 5;
//       controller.pendingTransactions.assignAll(
//         List.generate(10, (i) => Transaction(id: '$i')),
//       );

//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenAnswer((_) async => []);

//       // Act
//       controller.nextPage();

//       // Assert - White Box: Validasi if branch (hasNextPage)
//       expect(controller.currentPage.value, equals(2));
//     });

//     test('harus call fetchPendingTransaction setelah increment', () async {
//       // Arrange
//       controller.currentPage.value = 1;
//       controller.itemsPerPage.value = 5;
//       controller.pendingTransactions.assignAll(
//         List.generate(10, (i) => Transaction(id: '$i')),
//       );

//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenAnswer((_) async => []);

//       // Act
//       controller.nextPage();
//       await Future.delayed(Duration.zero);

//       // Assert - White Box: Validasi method call sequence
//       verify(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .called(greaterThanOrEqualTo(1));
//     });
//   });

//   group('TransactionController - prevPage - White Box Testing', () {
    
//     test('harus decrement currentPage ketika hasPrevPage true', () async {
//       // Arrange
//       controller.currentPage.value = 2;

//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenAnswer((_) async => []);

//       // Act
//       controller.prevPage();

//       // Assert - White Box: Validasi if branch (hasPrevPage)
//       expect(controller.currentPage.value, equals(1));
//     });
//   });

//   group('TransactionController - cashTransaction - White Box Testing', () {
    
//     test('harus call createCashTransaction dengan data yang benar', () async {
//       // Arrange
//       controller.amountPaid.value = 50000;
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 2,
//       ));

//       final mockResponse = Transaction(
//         id: 'trx123',
//         paymentType: 'CASH',
//       );

//       when(() => mockCreateCashTransaction(any()))
//           .thenAnswer((_) async => mockResponse);

//       // Act
//       await controller.cashTransaction();

//       // Assert - White Box: Validasi parameter Transaction
//       final captured = verify(() => mockCreateCashTransaction(captureAny()))
//           .captured
//           .single as Transaction;

//       expect(captured.paymentType, equals('CASH'));
//       expect(captured.amountPaid, equals(50000));
//       expect(captured.discount, equals(0));
//       expect(captured.items.length, equals(1));
//     });

//     test('harus clear cartItems setelah sukses', () async {
//       // Arrange
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 1,
//       ));

//       final mockResponse = Transaction(
//         id: 'trx123',
//         paymentType: 'CASH',
//       );

//       when(() => mockCreateCashTransaction(any()))
//           .thenAnswer((_) async => mockResponse);

//       // Act
//       await controller.cashTransaction();

//       // Assert - White Box: Validasi cart cleanup
//       expect(controller.cartItems.length, equals(0));
//     });

//     test('harus set errorMessage ketika ApiFailure', () async {
//       // Arrange
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 1,
//       ));

//       when(() => mockCreateCashTransaction(any()))
//           .thenThrow(ApiFailure('Insufficient stock', statusCode: 400));

//       // Act
//       await controller.cashTransaction();

//       // Assert - White Box: Validasi ApiFailure catch block
//       expect(controller.errorMessage.value, equals('Insufficient stock'));
//     });

//     test('harus set errorMessage ketika generic exception', () async {
//       // Arrange
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 1,
//       ));

//       when(() => mockCreateCashTransaction(any()))
//           .thenThrow(Exception('Unknown error'));

//       // Act
//       await controller.cashTransaction();

//       // Assert - White Box: Validasi generic catch block
//       expect(controller.errorMessage.value, equals('Terjadi kesalahan tidak terduga'));
//     });

//     test('harus set isLoading false di finally block', () async {
//       // Arrange
//       controller.cartItems.add(TransactionItem(
//         productId: 'p1',
//         productName: 'Product',
//         price: 10000,
//         quantity: 1,
//       ));

//       when(() => mockCreateCashTransaction(any()))
//           .thenThrow(Exception('Error'));

//       // Act
//       await controller.cashTransaction();

//       // Assert - White Box: Validasi cleanup di finally
//       expect(controller.isLoading.value, isFalse);
//     });
//   });

//   group('TransactionController - fetchTransactionById - White Box Testing', () {
    
//     test('harus call getTransactionById dengan id yang benar', () async {
//       // Arrange
//       const transactionId = 'trx123';
//       final mockTransaction = Transaction(
//         id: transactionId,
//         paymentType: 'CASH',
//       );

//       when(() => mockGetTransactionById(transactionId))
//           .thenAnswer((_) async => mockTransaction);

//       // Act
//       await controller.fetchTransactionById(transactionId);

//       // Assert - White Box: Validasi parameter passing
//       verify(() => mockGetTransactionById(transactionId)).called(1);
//     });

//     test('harus update transaction state dengan hasil dari use case', () async {
//       // Arrange
//       const transactionId = 'trx123';
//       final mockTransaction = Transaction(
//         id: transactionId,
//         paymentType: 'MIDTRANS',
//       );

//       when(() => mockGetTransactionById(transactionId))
//           .thenAnswer((_) async => mockTransaction);

//       // Act
//       await controller.fetchTransactionById(transactionId);

//       // Assert - White Box: Validasi state update
//       expect(controller.transaction.value, equals(mockTransaction));
//       expect(controller.transaction.value?.id, equals(transactionId));
//     });

//     test('harus set isLoading dengan benar', () async {
//       // Arrange
//       const transactionId = 'trx123';
//       final mockTransaction = Transaction(id: transactionId);

//       when(() => mockGetTransactionById(transactionId))
//           .thenAnswer((_) async => mockTransaction);

//       // Act
//       final future = controller.fetchTransactionById(transactionId);

//       // Assert - White Box: Validasi loading states
//       expect(controller.isLoading.value, isTrue);

//       await future;

//       expect(controller.isLoading.value, isFalse);
//     });
//   });

//   group('TransactionController - fetchPendingTransaction - White Box Testing', () {
    
//     test('harus call getPendingTransaction dengan pagination params', () async {
//       // Arrange
//       controller.currentPage.value = 2;
//       controller.itemsPerPage.value = 5;

//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenAnswer((_) async => []);

//       // Act
//       await controller.fetchPendingTransaction();

//       // Assert - White Box: Validasi parameter calculation
//       final captured = verify(() => mockGetPendingTransaction(
//         captureAny(),
//         captureAny(),
//         captureAny(),
//         captureAny(),
//       )).captured;

//       expect(captured[2], equals(5)); // limit
//       expect(captured[3], equals(5)); // skip = (2-1) * 5
//     });

//     test('harus update pendingTransactions dengan hasil dari use case', () async {
//       // Arrange
//       final mockTransactions = [
//         Transaction(id: '1', paymentType: 'CASH'),
//         Transaction(id: '2', paymentType: 'MIDTRANS'),
//       ];

//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenAnswer((_) async => mockTransactions);

//       // Act
//       await controller.fetchPendingTransaction();

//       // Assert - White Box: Validasi state update
//       expect(controller.pendingTransactions.length, equals(2));
//       expect(controller.pendingTransactions[0].id, equals('1'));
//     });

//     test('harus set errorMessage ketika ApiFailure', () async {
//       // Arrange
//       when(() => mockGetPendingTransaction(any(), any(), any(), any()))
//           .thenThrow(ApiFailure('Network error'));

//       // Act
//       await controller.fetchPendingTransaction();

//       // Assert - White Box: Validasi ApiFailure catch
//       expect(controller.errorMessage.value, equals('Network error'));
//     });
//   });
// }