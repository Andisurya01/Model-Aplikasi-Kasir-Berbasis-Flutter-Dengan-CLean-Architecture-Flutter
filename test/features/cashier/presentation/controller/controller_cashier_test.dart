// ========================================
// WHITE BOX TESTING - TRANSACTION CONTROLLER
// test/features/cashier/presentation/controllers/transaction_controller_test.dart
// ========================================
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
import 'package:project_skripsi/features/cashier/domain/entities/transaction_item.dart';
import 'package:project_skripsi/features/cashier/domain/entities/payment.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_cash_transaction.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_pending_transaction.dart';
import 'package:project_skripsi/features/cashier/presentation/controllers/transaction_controller.dart';

// Mock classes
class MockCreateTransaction extends Mock implements CreateTransaction {}

class MockCreateCashTransaction extends Mock implements CreateCashTransaction {}

class MockGetTransactionById extends Mock implements GetTransactionById {}

class MockGetPendingTransaction extends Mock implements GetPendingTransaction {}

// Fake classes untuk registerFallbackValue
class FakeTransaction extends Fake implements Transaction {}

void main() {
  late TransactionController controller;
  late MockCreateTransaction mockCreateTransaction;
  late MockCreateCashTransaction mockCreateCashTransaction;
  late MockGetTransactionById mockGetTransactionById;
  late MockGetPendingTransaction mockGetPendingTransaction;

  setUpAll(() {
    registerFallbackValue(FakeTransaction());
  });

  setUp(() {
    mockCreateTransaction = MockCreateTransaction();
    mockCreateCashTransaction = MockCreateCashTransaction();
    mockGetTransactionById = MockGetTransactionById();
    mockGetPendingTransaction = MockGetPendingTransaction();

    controller = TransactionController(
      mockCreateTransaction,
      mockGetTransactionById,
      mockGetPendingTransaction,
      mockCreateCashTransaction,
    );

    when(
      () => mockGetPendingTransaction.call(any(), any(), any(), any()),
    ).thenAnswer((_) async => []);
  });

  tearDown(() {
    Get.reset();
  });

  group('TransactionController - Cart Management', () {
    test('harus menambahkan item baru ke cart', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
      );

      // Act
      controller.addToCart(item);

      // Assert - White Box: Validasi state management
      expect(controller.cartItems.length, equals(1));
      expect(controller.cartItems[0].productId, equals('prod-1'));
      expect(controller.cartItems[0].quantity, equals(1));
    });

    test('harus menambah quantity jika produk sudah ada di cart', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
      );

      controller.addToCart(item);

      // Act - add same product again
      controller.addToCart(item);

      // Assert - White Box: Validasi logic penambahan quantity
      expect(controller.cartItems.length, equals(1));
      expect(controller.cartItems[0].quantity, equals(2));
    });

    test('harus maintain semua properties item saat menambah quantity', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
        image: 'kopi.jpg',
      );

      controller.addToCart(item);
      controller.addToCart(item);

      // Assert - White Box: Validasi semua field tetap sama
      final cartItem = controller.cartItems[0];
      expect(cartItem.productId, equals('prod-1'));
      expect(cartItem.productName, equals('Kopi'));
      expect(cartItem.price, equals(15000));
      expect(cartItem.quantity, equals(2));
      expect(cartItem.image, equals('kopi.jpg'));
    });

    test('harus mengurangi quantity saat decreaseQuantity', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 3,
      );
      controller.addToCart(item);

      // Act
      controller.decreaseQuantity('prod-1');

      // Assert - White Box: Validasi decrement logic
      expect(controller.cartItems[0].quantity, equals(2));
    });

    test('harus remove item jika quantity menjadi 0 setelah decrease', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
      );
      controller.addToCart(item);

      // Act
      controller.decreaseQuantity('prod-1');

      // Assert - White Box: Validasi conditional removal
      expect(controller.cartItems.length, equals(0));
    });

    test(
      'harus tidak melakukan apa-apa jika decreaseQuantity produk yang tidak ada',
      () {
        // Arrange
        final item = TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 1,
        );
        controller.addToCart(item);

        // Act
        controller.decreaseQuantity('prod-999');

        // Assert - White Box: Validasi conditional branch (not found)
        expect(controller.cartItems.length, equals(1));
        expect(controller.cartItems[0].quantity, equals(1));
      },
    );

    test('harus menambah quantity saat increaseQuantity', () {
      // Arrange
      final item = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
      );
      controller.addToCart(item);

      // Act
      controller.increaseQuantity('prod-1');

      // Assert - White Box: Validasi increment logic
      expect(controller.cartItems[0].quantity, equals(2));
    });

    test(
      'harus tidak melakukan apa-apa jika increaseQuantity produk yang tidak ada',
      () {
        // Arrange
        final item = TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 1,
        );
        controller.addToCart(item);

        // Act
        controller.increaseQuantity('prod-999');

        // Assert - White Box: Validasi conditional branch (not found)
        expect(controller.cartItems.length, equals(1));
        expect(controller.cartItems[0].quantity, equals(1));
      },
    );

    test('harus menghapus item dari cart', () {
      final item1 = TransactionItem(
        productId: 'prod-1',
        productName: 'Kopi',
        price: 15000,
        quantity: 1,
      );
      final item2 = TransactionItem(
        productId: 'prod-2',
        productName: 'Teh',
        price: 10000,
        quantity: 1,
      );
      controller.addToCart(item1);
      controller.addToCart(item2);

      controller.removeFromCart('prod-1');

      expect(controller.cartItems.length, equals(1));
      expect(controller.cartItems[0].productId, equals('prod-2'));
    });

    test('harus menghitung total price dengan benar', () {
      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.addToCart(
        TransactionItem(
          productId: 'prod-2',
          productName: 'Teh',
          price: 10000,
          quantity: 1,
        ),
      );

      // Act
      final total = controller.totalPrice;
      expect(total, equals(40000));
    });

    test('harus return 0 jika cart kosong', () {
      final total = controller.totalPrice;

      expect(total, equals(0));
    });
  });

  group('TransactionController - cashTransaction', () {
    test('harus set isLoading true saat mulai', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        items: [],

        payment: Payment(transactionId: 'trx-123'),
        // items:
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      final future = controller.cashTransaction();

      // Assert - White Box: Validasi state management (loading start)
      expect(controller.isLoading.value, true);

      await future;
    });

    test('harus call createCashTransaction dengan data yang benar', () async {
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        payment: Payment(transactionId: 'trx-123'),
        items: [
          // TransactionItem(
          //   productId: 'prod-1',
          //   productName: 'Kopi',
          //   price: 15000,
          //   quantity: 1,
          // ),
        ],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi business logic call
      final captured =
          verify(() => mockCreateCashTransaction.call(captureAny())).captured;
      final capturedTransaction = captured.first as Transaction;

      expect(capturedTransaction.paymentType, equals('CASH'));
      expect(capturedTransaction.discount, equals(0));
      expect(capturedTransaction.amountPaid, equals(50000));
      expect(capturedTransaction.items.length, equals(1));
      expect(capturedTransaction.items[0].productId, equals('prod-1'));
    });

    test('harus clear cart setelah transaksi berhasil', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        payment: Payment(transactionId: 'trx-123'),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi cleanup logic
      expect(controller.cartItems.length, equals(0));
    });

    test('harus set transactionId setelah transaksi berhasil', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        payment: Payment(transactionId: 'pay-456'),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi state update
      expect(controller.transactionId.value, equals('pay-456'));
    });

    test('harus set isLoading false setelah selesai', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        payment: Payment(transactionId: 'trx-123'),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi loading end
      expect(controller.isLoading.value, false);
    });

    test('harus handle ApiFailure dengan benar', () async {
      // Arrange
      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenThrow(ApiFailure('Stok tidak mencukupi', statusCode: 400));

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi error handling path
      expect(controller.errorMessage.value, equals('Stok tidak mencukupi'));
      expect(controller.isLoading.value, false);
    });

    test('harus handle unexpected exception', () async {
      // Arrange
      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );
      controller.amountPaid.value = 50000;

      when(
        () => mockCreateCashTransaction.call(any()),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      await controller.cashTransaction();

      // Assert - White Box: Validasi fallback error path
      expect(
        controller.errorMessage.value,
        equals('Terjadi kesalahan tidak terduga'),
      );
      expect(controller.isLoading.value, false);
    });
  });

  group('TransactionController - submitTransaction (Midtrans)', () {
    test('harus set isLoading true saat mulai', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'MIDTRANS',
        total: 30000,
        items: [],
        payment: Payment(
          transactionId: 'trx-123',
          redirectUrl: 'https://midtrans.com/payment/xyz',
        ),
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );

      when(
        () => mockCreateTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      final future = controller.submitTransaction();

      // Assert - White Box: Validasi state management
      expect(controller.isLoading.value, true);

      await future;
    });

    test('harus call createTransaction dengan paymentType MIDTRANS', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'MIDTRANS',
        total: 30000,
        payment: Payment(
          transactionId: 'trx-123',
          redirectUrl: 'https://midtrans.com/payment/xyz',
        ),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );

      when(
        () => mockCreateTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.submitTransaction();

      // Assert - White Box: Validasi business logic call
      final captured =
          verify(() => mockCreateTransaction.call(captureAny())).captured;
      final capturedTransaction = captured.first as Transaction;

      expect(capturedTransaction.paymentType, equals('MIDTRANS'));
      expect(capturedTransaction.discount, equals(0));
      expect(capturedTransaction.items.length, equals(1));
    });

    test('harus clear cart jika redirect URL ada', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'MIDTRANS',
        total: 30000,
        payment: Payment(
          transactionId: 'trx-123',
          redirectUrl: 'https://midtrans.com/payment/xyz',
        ),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );

      when(
        () => mockCreateTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.submitTransaction();

      // Assert - White Box: Validasi conditional cleanup
      expect(controller.cartItems.length, equals(0));
    });

    test('harus tidak clear cart jika redirect URL null', () async {
      // Arrange
      final successTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'MIDTRANS',
        total: 30000,
        payment: Payment(
          transactionId: 'trx-123',
          redirectUrl: null, // ✅ No redirect URL
        ),
        items: [],
      );

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );

      when(
        () => mockCreateTransaction.call(any()),
      ).thenAnswer((_) async => successTransaction);

      // Act
      await controller.submitTransaction();

      // Assert - White Box: Validasi conditional branch (no redirect)
      expect(controller.cartItems.length, equals(1)); // Cart tidak di-clear
    });

    test('harus set isLoading false di finally block', () async {
      // Arrange
      when(
        () => mockCreateTransaction.call(any()),
      ).thenThrow(Exception('Error'));

      controller.addToCart(
        TransactionItem(
          productId: 'prod-1',
          productName: 'Kopi',
          price: 15000,
          quantity: 2,
        ),
      );

      // Act
      await controller.submitTransaction();

      // Assert - White Box: Validasi cleanup di finally
      expect(controller.isLoading.value, false);
    });
  });

  group('TransactionController - fetchTransactionById', () {
    test('harus set isLoading true saat mulai', () async {
      // Arrange
      final mockTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        items: [
          TransactionItem(
            productId: 'prod-1',
            productName: 'Kopi',
            price: 15000,
            quantity: 2,
          ),
        ],
      );

      when(
        () => mockGetTransactionById.call(any()),
      ).thenAnswer((_) async => mockTransaction);

      // Act
      final future = controller.fetchTransactionById('trx-123');

      // Assert - White Box: Validasi state management
      expect(controller.isLoading.value, true);

      await future;
    });

    test('harus call getTransactionById dengan id yang benar', () async {
      // Arrange
      final mockTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        items: [],
      );

      when(
        () => mockGetTransactionById.call(any()),
      ).thenAnswer((_) async => mockTransaction);

      // Act
      await controller.fetchTransactionById('trx-123');

      // Assert - White Box: Validasi method call
      verify(() => mockGetTransactionById.call('trx-123')).called(1);
    });

    test('harus set transaction value setelah fetch berhasil', () async {
      // Arrange
      final mockTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        cashierName: 'John Doe',
        items: [
          TransactionItem(
            productId: 'prod-1',
            productName: 'Kopi',
            price: 15000,
            quantity: 2,
          ),
        ],
      );

      when(
        () => mockGetTransactionById.call(any()),
      ).thenAnswer((_) async => mockTransaction);

      // Act
      await controller.fetchTransactionById('trx-123');

      // Assert - White Box: Validasi state update
      expect(controller.transaction.value, isNotNull);
      expect(controller.transaction.value?.id, equals('trx-123'));
      expect(controller.transaction.value?.cashierName, equals('John Doe'));
      expect(controller.transaction.value?.items.length, equals(1));
    });

    test('harus set isLoading false setelah selesai', () async {
      // Arrange
      final mockTransaction = Transaction(
        id: 'trx-123',
        paymentType: 'CASH',
        total: 30000,
        items: [],
      );

      when(
        () => mockGetTransactionById.call(any()),
      ).thenAnswer((_) async => mockTransaction);

      // Act
      await controller.fetchTransactionById('trx-123');

      // Assert - White Box: Validasi loading end
      expect(controller.isLoading.value, false);
    });

    test('harus set isLoading false saat error', () async {
      // Arrange
      when(
        () => mockGetTransactionById.call(any()),
      ).thenThrow(Exception('Error'));

      // Act
      await controller.fetchTransactionById('trx-123');

      // Assert - White Box: Validasi error handling
      expect(controller.isLoading.value, false);
    });
  });

  group('TransactionController - fetchPendingTransaction', () {
    // test(
    //   'harus call getPendingTransaction dengan parameters yang benar',
    //   () async {
    //     // Arrange
    //     final mockTransactions = [
    //       Transaction(
    //         id: 'trx-1',
    //         paymentType: 'MIDTRANS',
    //         status: 'PENDING',
    //         items: [],
    //       ),
    //     ];

    //     when(
    //       () => mockGetPendingTransaction.call(any(), any(), any(), any()),
    //     ).thenAnswer((_) async => mockTransactions);

    //     // Act
    //     await controller.fetchPendingTransaction();

    //     // Assert - White Box: Validasi method call dengan parameters
    //     verify(
    //       () => mockGetPendingTransaction.call(
    //         any(), // startDate
    //         any(), // endDate
    //         5, // itemsPerPage default
    //         0, // skip (currentPage-1 * itemsPerPage)
    //       ),
    //     ).called(1);
    //   },
    // );

    test('harus update pendingTransactions setelah fetch berhasil', () async {
      // Arrange
      final mockTransactions = [
        Transaction(
          id: 'trx-1',
          paymentType: 'MIDTRANS',
          status: 'PENDING',
          items: [],
        ),
        Transaction(
          id: 'trx-2',
          paymentType: 'CASH',
          status: 'PENDING',
          items: [],
        ),
      ];

      when(
        () => mockGetPendingTransaction.call(any(), any(), any(), any()),
      ).thenAnswer((_) async => mockTransactions);

      // Act
      await controller.fetchPendingTransaction();

      // Assert - White Box: Validasi state update
      expect(controller.pendingTransactions.length, equals(2));
      expect(controller.pendingTransactions[0].id, equals('trx-1'));
      expect(controller.pendingTransactions[1].id, equals('trx-2'));
    });

    test('harus set errorMessage saat ApiFailure', () async {
      // Arrange
      when(
        () => mockGetPendingTransaction.call(any(), any(), any(), any()),
      ).thenThrow(ApiFailure('Failed to load', statusCode: 500));

      // Act
      await controller.fetchPendingTransaction();

      // Assert - White Box: Validasi error handling
      expect(controller.errorMessage.value, equals('Failed to load'));
      expect(controller.isLoading.value, false);
    });

    test('harus calculate skip based on currentPage', () async {
      // Arrange
      final mockTransactions = [
        Transaction(id: 'trx-1', paymentType: 'CASH', items: []),
      ];

      when(
        () => mockGetPendingTransaction.call(any(), any(), any(), any()),
      ).thenAnswer((_) async => mockTransactions);

      controller.currentPage.value = 3;
      controller.itemsPerPage.value = 10;

      // Act
      await controller.fetchPendingTransaction();

      // Assert - White Box: Validasi calculation logic
      final captured =
          verify(
            () => mockGetPendingTransaction.call(
              any(),
              any(),
              captureAny(),
              captureAny(),
            ),
          ).captured;

      final limit = captured[0] as int;
      final skip = captured[1] as int;

      expect(limit, equals(10));
      expect(skip, equals(20)); // (3-1) * 10
    });
  });

  group('TransactionController - Pagination', () {
    test('harus calculate totalPages dengan benar', () {
      // Arrange - Add 12 transactions, itemsPerPage = 5
      for (int i = 0; i < 12; i++) {
        controller.pendingTransactions.add(
          Transaction(id: 'trx-$i', paymentType: 'CASH', items: []),
        );
      }

      // Act
      final totalPages = controller.totalPages;

      // Assert - White Box: Validasi calculation (12 / 5) + 1 = 3
      expect(totalPages, equals(3));
    });

    test('hasNextPage harus return true jika currentPage < totalPages', () {
      // Arrange
      controller.currentPage.value = 1;
      for (int i = 0; i < 10; i++) {
        controller.pendingTransactions.add(
          Transaction(id: 'trx-$i', paymentType: 'CASH', items: []),
        );
      }

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasNextPage, true);
    });

    test('hasNextPage harus return false jika currentPage >= totalPages', () {
      // Arrange
      controller.currentPage.value = 2;
      for (int i = 0; i < 5; i++) {
        controller.pendingTransactions.add(
          Transaction(id: 'trx-$i', paymentType: 'CASH', items: []),
        );
      }

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasNextPage, false);
    });

    test('hasPrevPage harus return true jika currentPage > 1', () {
      // Arrange
      controller.currentPage.value = 2;

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasPrevPage, true);
    });

    test('hasPrevPage harus return false jika currentPage == 1', () {
      // Arrange
      controller.currentPage.value = 1;

      // Act & Assert - White Box: Validasi conditional
      expect(controller.hasPrevPage, false);
    });

    test(
      'nextPage harus increment currentPage jika hasNextPage true',
      () async {
        // Arrange
        for (int i = 0; i < 10; i++) {
          controller.pendingTransactions.add(
            Transaction(id: 'trx-$i', paymentType: 'CASH', items: []),
          );
        }

        when(
          () => mockGetPendingTransaction.call(any(), any(), any(), any()),
        ).thenAnswer((_) async => []);

        controller.currentPage.value = 1;

        // Act
        controller.nextPage();

        // Assert - White Box: Validasi increment logic
        expect(controller.currentPage.value, equals(2));
      },
    );

    test('nextPage tidak melakukan apa-apa jika hasNextPage false', () async {
      // Arrange
      controller.currentPage.value = 2;
      controller.pendingTransactions.add(
        Transaction(id: 'trx-1', paymentType: 'CASH', items: []),
      );

      // Act
      controller.nextPage();

      // Assert - White Box: Validasi conditional branch
      expect(controller.currentPage.value, equals(2)); // Tidak berubah
    });

    test(
      'prevPage harus decrement currentPage jika hasPrevPage true',
      () async {
        // Arrange
        when(
          () => mockGetPendingTransaction.call(any(), any(), any(), any()),
        ).thenAnswer((_) async => []);

        controller.currentPage.value = 3;

        // Act
        controller.prevPage();

        // Assert - White Box: Validasi decrement logic
        expect(controller.currentPage.value, equals(2));
      },
    );
  });
}
    // test('prevPage tidak melakukan apa-apa jika hasPrevPage false', () async {
    //   // Arrange
    //   controller.currentPage.value = 1;

    //   // Act
    //   controller.prevPage();

    //   // Assert - White Box: Validasi conditional branch
    //   expect