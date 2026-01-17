import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/inventory/data/datasources/product_api.dart';
import 'package:project_skripsi/features/inventory/data/models/product.dart';

// Mock classes
class MockDio extends Mock implements Dio {}
class MockResponse extends Mock implements Response {}
class FakeRequestOptions extends Fake implements RequestOptions {}

void main() {
  late ProductApiInventory dataSource;
  late MockDio mockDio;

  setUpAll(() {
    registerFallbackValue(FakeRequestOptions());
  });

  setUp(() {
    mockDio = MockDio();
    dataSource = ProductApiInventory(mockDio);
  });

  group('ProductApiInventory - getProducts - White Box Testing', () {
    
    test('harus call dio.get dengan endpoint yang benar', () async {
      // Arrange
      final mockData = [
        {'id': '1', 'name': 'Product 1'},
      ];
      
      when(() => mockDio.get('/products')).thenAnswer(
        (_) async => Response(
          data: mockData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act
      await dataSource.getProducts();

      // Assert - White Box: Validasi endpoint call
      verify(() => mockDio.get('/products')).called(1);
    });

    test('harus return data dari response.data', () async {
      // Arrange
      final mockData = [
        {'id': '1', 'name': 'Product 1'},
        {'id': '2', 'name': 'Product 2'},
      ];
      
      when(() => mockDio.get('/products')).thenAnswer(
        (_) async => Response(
          data: mockData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act
      final result = await dataSource.getProducts();

      // Assert - White Box: Validasi return value dari try block
      expect(result, equals(mockData));
      expect(result.length, equals(2));
    });

    test('harus rethrow exception ketika terjadi error', () async {
      // Arrange
      when(() => mockDio.get('/products'))
          .thenThrow(Exception('Network error'));

      // Act & Assert - White Box: Validasi catch block (rethrow)
      expect(
        () => dataSource.getProducts(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('ProductApiInventory - createProduct - White Box Testing', () {
    
    late InventoryProductModel mockProduct;

    setUp(() {
      mockProduct = InventoryProductModel(
        id: '1',
        name: 'Test Product',
        description: 'Description',
        categoryId: 'cat1',
        price: 10000,
        stock: 0,
        isActive: true,
      );
    });

    test('harus call dio.post dengan endpoint dan data yang benar', () async {
      // Arrange
      final mockFormData = FormData();
      
      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: {'id': '1', 'name': 'Test Product'},
          statusCode: 201,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act
      await dataSource.createProduct(mockProduct);

      // Assert - White Box: Validasi API call dengan multipart/form-data
      verify(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options', that: isA<Options>()),
      )).called(1);
    });

    test('harus return InventoryProductModel ketika status 201', () async {
      // Arrange
      final responseData = {
        'id': '1',
        'name': 'Test Product',
        'description': 'Description',
        'category_id': 'cat1',
        'price': 10000,
        'stock': 0,
        'is_active': true,
      };

      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 201,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act
      final result = await dataSource.createProduct(mockProduct);

      // Assert - White Box: Validasi if branch (statusCode == 201)
      expect(result, isA<InventoryProductModel>());
      expect(result.name, equals('Test Product'));
    });

    test('harus return InventoryProductModel ketika status 200', () async {
      // Arrange
      final responseData = {
        'id': '1',
        'name': 'Test Product',
        'description': 'Description',
        'category_id': 'cat1',
        'price': 10000,
        'stock': 0,
        'is_active': true,
      };

      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act
      final result = await dataSource.createProduct(mockProduct);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result, isA<InventoryProductModel>());
    });

    test('harus throw ApiFailure ketika status code bukan 200/201', () async {
      // Arrange
      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: {'message': 'Validation error'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      // Act & Assert - White Box: Validasi else branch dari if (statusCode)
      expect(
        () => dataSource.createProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Validation error',
        )),
      );
    });

    test('harus throw ApiFailure dengan message dari response ketika DioException dengan message di data', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products'),
        response: Response(
          data: {'message': 'Custom error message'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/products'),
        ),
      );

      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch block - if (data['message'] != null)
      expect(
        () => dataSource.createProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Custom error message',
        )),
      );
    });

    test('harus throw ApiFailure dengan dio message ketika DioException tanpa message di data', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products'),
        message: 'Connection timeout',
      );

      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenThrow(dioError);

      // Act & Assert - White Box: Validasi else if (e.message != null)
      expect(
        () => dataSource.createProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Connection timeout',
        )),
      );
    });

    test('harus throw ApiFailure dengan pesan default ketika generic exception', () async {
      // Arrange
      when(() => mockDio.post(
        '/products',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenThrow(Exception('Random error'));

      // Act & Assert - White Box: Validasi generic catch block
      expect(
        () => dataSource.createProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Gagal terhubung ke server',
        )),
      );
    });
  });

  group('ProductApiInventory - changeStatus - White Box Testing', () {
    
    test('harus call dio.post dengan endpoint yang benar', () async {
      // Arrange
      const productId = '123';
      final responseData = {
        'id': productId,
        'is_active': false,
      };

      when(() => mockDio.post('/products/change_status/$productId'))
          .thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/change_status/$productId'),
        ),
      );

      // Act
      await dataSource.changeStatus(productId);

      // Assert - White Box: Validasi endpoint dengan parameter id
      verify(() => mockDio.post('/products/change_status/$productId')).called(1);
    });

    test('harus return InventoryProductModel ketika status 200', () async {
      // Arrange
      const productId = '123';
      final responseData = {
        'id': productId,
        'name': 'Product',
        'is_active': false,
      };

      when(() => mockDio.post('/products/change_status/$productId'))
          .thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/change_status/$productId'),
        ),
      );

      // Act
      final result = await dataSource.changeStatus(productId);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result, isA<InventoryProductModel>());
    });

    test('harus throw ApiFailure ketika status bukan 200', () async {
      // Arrange
      const productId = '123';

      when(() => mockDio.post('/products/change_status/$productId'))
          .thenAnswer(
        (_) async => Response(
          data: {'message': 'Not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/products/change_status/$productId'),
        ),
      );

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.changeStatus(productId),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus throw ApiFailure ketika DioException', () async {
      // Arrange
      const productId = '123';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products/change_status/$productId'),
        response: Response(
          data: {'message': 'Server error'},
          statusCode: 500,
          requestOptions: RequestOptions(path: '/products/change_status/$productId'),
        ),
      );

      when(() => mockDio.post('/products/change_status/$productId'))
          .thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch block
      expect(
        () => dataSource.changeStatus(productId),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus throw ApiFailure dengan pesan default ketika generic exception', () async {
      // Arrange
      const productId = '123';

      when(() => mockDio.post('/products/change_status/$productId'))
          .thenThrow(Exception('Random error'));

      // Act & Assert - White Box: Validasi generic catch block
      expect(
        () => dataSource.changeStatus(productId),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Gagal terhubung ke server',
        )),
      );
    });
  });

  group('ProductApiInventory - updateProduct - White Box Testing', () {
    
    late InventoryProductModel mockProduct;

    setUp(() {
      mockProduct = InventoryProductModel(
        id: '123',
        name: 'Updated Product',
        description: 'Updated Description',
        categoryId: 'cat1',
        price: 15000,
        stock: 10,
        isActive: true,
      );
    });

    test('harus call dio.put dengan endpoint yang benar', () async {
      // Arrange
      final responseData = {
        'id': '123',
        'name': 'Updated Product',
      };

      when(() => mockDio.put(
        '/products/${mockProduct.id}',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/${mockProduct.id}'),
        ),
      );

      // Act
      await dataSource.updateProduct(mockProduct);

      // Assert - White Box: Validasi endpoint PUT dengan ID
      verify(() => mockDio.put(
        '/products/${mockProduct.id}',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).called(1);
    });

    test('harus return InventoryProductModel ketika status 200', () async {
      // Arrange
      final responseData = {
        'id': '123',
        'name': 'Updated Product',
        'price': 15000,
      };

      when(() => mockDio.put(
        '/products/${mockProduct.id}',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/${mockProduct.id}'),
        ),
      );

      // Act
      final result = await dataSource.updateProduct(mockProduct);

      // Assert - White Box: Validasi if branch (statusCode == 200 || 201)
      expect(result, isA<InventoryProductModel>());
    });

    test('harus throw ApiFailure ketika DioException dengan message di response', () async {
      // Arrange
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products/${mockProduct.id}'),
        response: Response(
          data: {'message': 'Validation failed'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/products/${mockProduct.id}'),
        ),
      );

      when(() => mockDio.put(
        '/products/${mockProduct.id}',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException dengan data['message']
      expect(
        () => dataSource.updateProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Validation failed',
        )),
      );
    });

    test('harus throw ApiFailure dengan pesan default ketika generic exception', () async {
      // Arrange
      when(() => mockDio.put(
        '/products/${mockProduct.id}',
        data: any(named: 'data'),
        options: any(named: 'options'),
      )).thenThrow(Exception('Network error'));

      // Act & Assert - White Box: Validasi generic catch block
      expect(
        () => dataSource.updateProduct(mockProduct),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Gagal terhubung ke server',
        )),
      );
    });
  });

  group('ProductApiInventory - getProductById - White Box Testing', () {
    
    test('harus call dio.get dengan endpoint dan id yang benar', () async {
      // Arrange
      const productId = '123';
      final responseData = {'id': productId, 'name': 'Product'};

      when(() => mockDio.get('/products/$productId')).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/$productId'),
        ),
      );

      // Act
      await dataSource.getProductById(productId);

      // Assert - White Box: Validasi endpoint dengan parameter id
      verify(() => mockDio.get('/products/$productId')).called(1);
    });

    test('harus return response.data ketika sukses', () async {
      // Arrange
      const productId = '123';
      final responseData = {'id': productId, 'name': 'Product'};

      when(() => mockDio.get('/products/$productId')).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/$productId'),
        ),
      );

      // Act
      final result = await dataSource.getProductById(productId);

      // Assert - White Box: Validasi return dari try block
      expect(result, equals(responseData));
    });

    test('harus throw Exception dengan message dari response ketika DioException', () async {
      // Arrange
      const productId = '123';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products/$productId'),
        response: Response(
          data: {'message': 'Product not found'},
          statusCode: 404,
          requestOptions: RequestOptions(path: '/products/$productId'),
        ),
      );

      when(() => mockDio.get('/products/$productId')).thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch dengan message extraction
      expect(
        () => dataSource.getProductById(productId),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Product not found'),
        )),
      );
    });

    test('harus rethrow exception ketika generic exception', () async {
      // Arrange
      const productId = '123';

      when(() => mockDio.get('/products/$productId'))
          .thenThrow(Exception('Unknown error'));

      // Act & Assert - White Box: Validasi generic catch block (rethrow)
      expect(
        () => dataSource.getProductById(productId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('ProductApiInventory - addStock - White Box Testing', () {
    
    test('harus call dio.post dengan endpoint dan data yang benar', () async {
      // Arrange
      const productId = '123';
      const quantityToAdd = 10;
      final responseData = {'id': productId, 'stock': 20};

      when(() => mockDio.post(
        '/products/add_stock/$productId',
        data: {'quantity': quantityToAdd},
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/add_stock/$productId'),
        ),
      );

      // Act
      await dataSource.addStock(productId, quantityToAdd);

      // Assert - White Box: Validasi API call dengan data quantity
      verify(() => mockDio.post(
        '/products/add_stock/$productId',
        data: {'quantity': quantityToAdd},
      )).called(1);
    });

    test('harus return InventoryProductModel ketika status 200', () async {
      // Arrange
      const productId = '123';
      const quantityToAdd = 10;
      final responseData = {
        'id': productId,
        'stock': 20,
      };

      when(() => mockDio.post(
        '/products/add_stock/$productId',
        data: {'quantity': quantityToAdd},
      )).thenAnswer(
        (_) async => Response(
          data: responseData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/add_stock/$productId'),
        ),
      );

      // Act
      final result = await dataSource.addStock(productId, quantityToAdd);

      // Assert - White Box: Validasi if branch (statusCode == 200)
      expect(result, isA<InventoryProductModel>());
    });

    test('harus throw ApiFailure ketika status bukan 200', () async {
      // Arrange
      const productId = '123';
      const quantityToAdd = 10;

      when(() => mockDio.post(
        '/products/add_stock/$productId',
        data: {'quantity': quantityToAdd},
      )).thenAnswer(
        (_) async => Response(
          data: {'message': 'Invalid quantity'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/products/add_stock/$productId'),
        ),
      );

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.addStock(productId, quantityToAdd),
        throwsA(isA<ApiFailure>()),
      );
    });
  });

  group('ProductApiInventory - getProductsByCategoryAndSearchInventory - White Box Testing', () {
    
    test('harus call dio.post dengan query parameters yang benar', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';
      final mockData = [
        {'id': '1', 'name': 'Nasi Goreng'},
      ];

      when(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).thenAnswer(
        (_) async => Response(
          data: mockData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/inventory/search'),
        ),
      );

      // Act
      await dataSource.getProductsByCategoryAndSearchInventory(category, searchQuery);

      // Assert - White Box: Validasi query parameters
      verify(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).called(1);
    });

    test('harus return list data ketika status 200', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';
      final mockData = [
        {'id': '1', 'name': 'Nasi Goreng'},
        {'id': '2', 'name': 'Nasi Uduk'},
      ];

      when(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).thenAnswer(
        (_) async => Response(
          data: mockData,
          statusCode: 200,
          requestOptions: RequestOptions(path: '/products/inventory/search'),
        ),
      );

      // Act
      final result = await dataSource.getProductsByCategoryAndSearchInventory(
        category,
        searchQuery,
      );

      // Assert - White Box: Validasi if branch (statusCode == 200 || 201)
      expect(result, equals(mockData));
      expect(result.length, equals(2));
    });

    test('harus return list data ketika status 201', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';
      final mockData = [{'id': '1', 'name': 'Nasi Goreng'}];

      when(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).thenAnswer(
        (_) async => Response(
          data: mockData,
          statusCode: 201,
          requestOptions: RequestOptions(path: '/products/inventory/search'),
        ),
      );

      // Act
      final result = await dataSource.getProductsByCategoryAndSearchInventory(
        category,
        searchQuery,
      );

      // Assert - White Box: Validasi if branch (statusCode == 201)
      expect(result, equals(mockData));
    });

    test('harus throw ApiFailure ketika status bukan 200/201', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';

      when(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).thenAnswer(
        (_) async => Response(
          data: {'message': 'Bad request'},
          statusCode: 400,
          requestOptions: RequestOptions(path: '/products/inventory/search'),
        ),
      );

      // Act & Assert - White Box: Validasi else branch
      expect(
        () => dataSource.getProductsByCategoryAndSearchInventory(category, searchQuery),
        throwsA(isA<ApiFailure>()),
      );
    });

    test('harus throw ApiFailure ketika DioException', () async {
      // Arrange
      const category = 'makanan';
      const searchQuery = 'nasi';
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/products/inventory/search'),
        response: Response(
          data: {'message': 'Server error'},
          statusCode: 500,
          requestOptions: RequestOptions(path: '/products/inventory/search'),
        ),
      );

      when(() => mockDio.post(
        '/products/inventory/search',
        queryParameters: {'category': category, 'search': searchQuery},
      )).thenThrow(dioError);

      // Act & Assert - White Box: Validasi DioException catch
      expect(
        () => dataSource.getProductsByCategoryAndSearchInventory(category, searchQuery),
        throwsA(isA<ApiFailure>().having(
          (e) => e.message,
          'message',
          'Server error',
        )),
      );
    });
  });
}