// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/category.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/product.dart';
// import 'package:project_skripsi/features/cashier/domain/entities/transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/repositories/category_repository.dart';
// import 'package:project_skripsi/features/cashier/domain/repositories/product_repository.dart';
// import 'package:project_skripsi/features/cashier/domain/repositories/transaction_repository.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/create_cash_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/create_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_categories.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_pending_transaction.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_products.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_products_by_category_and_search.dart';
// import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';

// // Mock Repositories
// class MockTransactionRepository extends Mock implements TransactionRepository {}
// class MockProductRepository extends Mock implements ProductRepository {}
// class MockCategoryRepository extends Mock implements CategoryRepositoryCashier {}
// class FakeTransaction extends Fake implements Transaction {}

// void main() {
//   late MockTransactionRepository mockTransactionRepo;
//   late MockProductRepository mockProductRepo;
//   late MockCategoryRepository mockCategoryRepo;

//   setUpAll(() {
//     registerFallbackValue(FakeTransaction());
//   });

//   setUp(() {
//     mockTransactionRepo = MockTransactionRepository();
//     mockProductRepo = MockProductRepository();
//     mockCategoryRepo = MockCategoryRepository();
//   });

//   group('CreateTransaction - White Box Testing', () {
//     late CreateTransaction useCase;

//     setUp(() {
//       useCase = CreateTransaction(mockTransactionRepo);
//     });

//     test('harus delegate transaction ke repository.createTransaction()', () async {
//       // Arrange
//       final transaction = Transaction(
//         paymentType: 'MIDTRANS',
//         items: [],
//       );

//       final mockResponse = Transaction(
//         id: 'trx123',
//         paymentType: 'MIDTRANS',
//       );

//       when(() => mockTransactionRepo.createTransaction(transaction))
//           .thenAnswer((_) async => mockResponse);

//       // Act
//       final result = await useCase(transaction);

//       // Assert - White Box: Validasi dependency call
//       verify(() => mockTransactionRepo.createTransaction(transaction)).called(1);
//       expect(result, equals(mockResponse));
//     });
//   });

//   group('CreateCashTransaction - White Box Testing', () {
//     late CreateCashTransaction useCase;

//     setUp(() {
//       useCase = CreateCashTransaction(mockTransactionRepo);
//     });

//     test('harus delegate transaction ke repository.createCashTransaction()', () async {
//       // Arrange
//       final transaction = Transaction(
//         paymentType: 'CASH',
//         amountPaid: 50000,
//         items: [],
//       );

//       final mockResponse = Transaction(
//         id: 'trx456',
//         paymentType: 'CASH',
//       );

//       when(() => mockTransactionRepo.createCashTransaction(transaction))
//           .thenAnswer((_) async => mockResponse);

//       // Act
//       final result = await useCase(transaction);

//       // Assert - White Box: Validasi parameter forwarding
//       verify(() => mockTransactionRepo.createCashTransaction(transaction)).called(1);
//       expect(result, equals(mockResponse));
//       expect(result.paymentType, equals('CASH'));
//     });
//   });

//   group('GetTransactionById - White Box Testing', () {
//     late GetTransactionById useCase;

//     setUp(() {
//       useCase = GetTransactionById(mockTransactionRepo);
//     });

//     test('harus delegate id ke repository.getTransactionById()', () async {
//       // Arrange
//       const transactionId = 'trx123';
//       final mockTransaction = Transaction(
//         id: transactionId,
//         paymentType: 'MIDTRANS',
//       );

//       when(() => mockTransactionRepo.getTransactionById(transactionId))
//           .thenAnswer((_) async => mockTransaction);

//       // Act
//       final result = await useCase(transactionId);

//       // Assert - White Box: Validasi parameter passing
//       verify(() => mockTransactionRepo.getTransactionById(transactionId)).called(1);
//       expect(result.id, equals(transactionId));
//     });
//   });

//   group('GetPendingTransaction - White Box Testing', () {
//     late GetPendingTransaction useCase;

//     setUp(() {
//       useCase = GetPendingTransaction(mockTransactionRepo);
//     });

//     test('harus pass semua parameters ke repository.getPendingTransaction()', () async {
//       // Arrange
//       const startDate = '2024-01-01';
//       const endDate = '2024-12-31';
//       const limit = 10;
//       const skip = 5;

//       final mockTransactions = [
//         Transaction(id: '1', paymentType: 'CASH'),
//         Transaction(id: '2', paymentType: 'MIDTRANS'),
//       ];

//       when(() => mockTransactionRepo.getPendingTransaction(
//             startDate,
//             endDate,
//             limit,
//             skip,
//           )).thenAnswer((_) async => mockTransactions);

//       // Act
//       final result = await useCase(startDate, endDate, limit, skip);

//       // Assert - White Box: Validasi multi-parameter forwarding
//       verify(() => mockTransactionRepo.getPendingTransaction(
//             startDate,
//             endDate,
//             limit,
//             skip,
//           )).called(1);
//       expect(result, equals(mockTransactions));
//       expect(result.length, equals(2));
//     });

//     test('harus handle null values untuk startDate dan endDate', () async {
//       // Arrange
//       const limit = 10;
//       const skip = 0;

//       final mockTransactions = [
//         Transaction(id: '1', paymentType: 'CASH'),
//       ];

//       when(() => mockTransactionRepo.getPendingTransaction(
//             null,
//             null,
//             limit,
//             skip,
//           )).thenAnswer((_) async => mockTransactions);

//       // Act
//       final result = await useCase(null, null, limit, skip);

//       // Assert - White Box: Validasi null parameter handling
//       verify(() => mockTransactionRepo.getPendingTransaction(
//             null,
//             null,
//             limit,
//             skip,
//           )).called(1);
//       expect(result, equals(mockTransactions));
//     });
//   });

//   group('GetProducts - White Box Testing', () {
//     late GetProducts useCase;

//     setUp(() {
//       useCase = GetProducts(mockProductRepo);
//     });

//     test('harus delegate call ke repository.getProducts()', () async {
//       // Arrange
//       final mockProducts = [
//         Product(id: '1', name: 'Product 1', price: 10000),
//         Product(id: '2', name: 'Product 2', price: 15000),
//       ];

//       when(() => mockProductRepo.getProducts())
//           .thenAnswer((_) async => mockProducts);

//       // Act
//       final result = await useCase();

//       // Assert - White Box: Validasi repository call
//       verify(() => mockProductRepo.getProducts()).called(1);
//       expect(result, equals(mockProducts));
//       expect(result.length, equals(2));
//     });
//   });

//   group('CashierGetProductsByCategoryAndSearch - White Box Testing', () {
//     late CashierGetProductsByCategoryAndSearch useCase;

//     setUp(() {
//       useCase = CashierGetProductsByCategoryAndSearch(mockProductRepo);
//     });

//     test('harus pass category dan searchQuery ke repository', () async {
//       // Arrange
//       const category = 'makanan';
//       const searchQuery = 'nasi';

//       final mockProducts = [
//         Product(id: '1', name: 'Nasi Goreng', price: 15000),
//         Product(id: '2', name: 'Nasi Uduk', price: 12000),
//       ];

//       when(() => mockProductRepo.getProductsByCategoryAndSearch(
//             category,
//             searchQuery,
//           )).thenAnswer((_) async => mockProducts);

//       // Act
//       final result = await useCase(category, searchQuery);

//       // Assert - White Box: Validasi dual-parameter forwarding
//       verify(() => mockProductRepo.getProductsByCategoryAndSearch(
//             category,
//             searchQuery,
//           )).called(1);
//       expect(result, equals(mockProducts));
//       expect(result[0].name, equals('Nasi Goreng'));
//     });

//     test('harus handle empty search query', () async {
//       // Arrange
//       const category = 'minuman';
//       const searchQuery = '';

//       final mockProducts = [
//         Product(id: '1', name: 'Teh', price: 5000),
//       ];

//       when(() => mockProductRepo.getProductsByCategoryAndSearch(
//             category,
//             searchQuery,
//           )).thenAnswer((_) async => mockProducts);

//       // Act
//       final result = await useCase(category, searchQuery);

//       // Assert - White Box: Validasi empty string handling
//       verify(() => mockProductRepo.getProductsByCategoryAndSearch(
//             category,
//             searchQuery,
//           )).called(1);
//       expect(result, equals(mockProducts));
//     });
//   });

//   group('GetCategoriesCashier - White Box Testing', () {
//     late GetCategoriesCashier useCase;

//     setUp(() {
//       useCase = GetCategoriesCashier(mockCategoryRepo);
//     });

//     test('harus delegate call ke repository.fetchCategories()', () async {
//       // Arrange
//       final mockCategories = [
//         Category(id: '1', name: 'Makanan'),
//         Category(id: '2', name: 'Minuman'),
//       ];

//       when(() => mockCategoryRepo.fetchCategories())
//           .thenAnswer((_) async => mockCategories);

//       // Act
//       final result = await useCase();

//       // Assert - White Box: Validasi repository delegation
//       verify(() => mockCategoryRepo.fetchCategories()).called(1);
//       expect(result, equals(mockCategories));
//       expect(result.length, equals(2));
//     });
//   });
// }