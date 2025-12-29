import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/report/data/datasources/report_api.dart';
import 'package:project_skripsi/features/report/data/repositories/api_report_repository.dart';

class MockReportApi extends Mock implements ReportApi {}

void main() {
  late ApiReportRepository repository;
  late MockReportApi mockReportApi;

  setUp(() {
    mockReportApi = MockReportApi();
    repository = ApiReportRepository(mockReportApi);
  });

  group('ApiReportRepository - getCashRevenue', () {
    test('harus call api.getCashRevenue dengan params yang benar', () async {
      // Arrange
      final mockData = {
        'total_revenue': 500000,
        'total_transactions': 25,
      };

      when(() => mockReportApi.getCashRevenue(any(), any()))
          .thenAnswer((_) async => mockData);

      // Act
      await repository.getCashRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi API call
      verify(() => mockReportApi.getCashRevenue('2024-01-01', '2024-01-31'))
          .called(1);
    });

    test('harus convert response ke ReportEntity', () async {
      // Arrange
      final mockData = {
        'total_revenue': 500000,
        'total_transactions': 25,
      };

      when(() => mockReportApi.getCashRevenue(any(), any()))
          .thenAnswer((_) async => mockData);

      // Act
      final result = await repository.getCashRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi conversion
      expect(result.totalRevenue, equals(500000));
      expect(result.totalTransactions, equals(25));
    });
  });

  group('ApiReportRepository - getTopProductsByRevenue', () {
    test('harus call api dengan semua parameters', () async {
      // Arrange
      final mockResponse = [
        {
          'product_name': 'Kopi',
          'total_revenue': 300000,
          'total_qty_sold': 20,
        }
      ];

      when(() => mockReportApi.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => mockResponse);

      // Act
      await repository.getTopProductsByRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
        take: 10,
        skip: 0,
      );

      // Assert - White Box: Validasi all params
      verify(() => mockReportApi.getTopProductsByRevenue(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
            take: 10,
            skip: 0,
          )).called(1);
    });

    test('harus convert list response ke list ReportEntity', () async {
      // Arrange
      final mockResponse = [
        {
          'product_name': 'Kopi',
          'total_revenue': 300000,
          'total_qty_sold': 20,
        },
        {
          'product_name': 'Teh',
          'total_revenue': 200000,
          'total_qty_sold': 15,
        }
      ];

      when(() => mockReportApi.getTopProductsByRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
            take: any(named: 'take'),
            skip: any(named: 'skip'),
          )).thenAnswer((_) async => mockResponse);

      // Act
      final result = await repository.getTopProductsByRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi list conversion
      expect(result.length, equals(2));
      expect(result[0].productName, equals('Kopi'));
      expect(result[0].totalRevenue, equals(300000));
      expect(result[1].productName, equals('Teh'));
    });
  });

  group('ApiReportRepository - getSummaryRevenue', () {
    test('harus call api dengan required params', () async {
      // Arrange
      final mockResponse = [
        {
          'date': '2024-01-01',
          'total_revenue': 100000,
          'total_transactions': 5,
          'total_qty_sold': 10,
        }
      ];

      when(() => mockReportApi.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenAnswer((_) async => mockResponse);

      // Act
      await repository.getSummaryRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi params
      verify(() => mockReportApi.getSummaryRevenue(
            startDate: '2024-01-01',
            endDate: '2024-01-31',
          )).called(1);
    });

    test('harus convert dengan fromJsonSummary method', () async {
      // Arrange
      final mockResponse = [
        {
          'date': '2024-01-01',
          'total_revenue': 100000,
          'total_transactions': 5,
          'total_qty_sold': 10,
        }
      ];

      when(() => mockReportApi.getSummaryRevenue(
            startDate: any(named: 'startDate'),
            endDate: any(named: 'endDate'),
          )).thenAnswer((_) async => mockResponse);

      // Act
      final result = await repository.getSummaryRevenue(
        startDate: '2024-01-01',
        endDate: '2024-01-31',
      );

      // Assert - White Box: Validasi parsing dengan fromJsonSummary
      expect(result.length, equals(1));
      expect(result[0].totalRevenue, equals(100000));
      expect(result[0].totalTransactions, equals(5));
      expect(result[0].date, isNotNull);
    });
  });

  group('ApiReportRepository - getTotalRevenue', () {
    test('harus call api dengan params yang benar', () async {
      // Arrange
      final mockData = {
        '_sum': {'total': 1000000}
      };

      when(() => mockReportApi.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockData);

      // Act
      await repository.getTotalRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi API call
      verify(() => mockReportApi.getTotalRevenue('2024-01-01', '2024-01-31'))
          .called(1);
    });

    test('harus convert dengan fromJsonTotal method', () async {
      // Arrange
      final mockData = {
        '_sum': {'total': 1000000}
      };

      when(() => mockReportApi.getTotalRevenue(any(), any()))
          .thenAnswer((_) async => mockData);

      // Act
      final result = await repository.getTotalRevenue('2024-01-01', '2024-01-31');

      // Assert - White Box: Validasi parsing dengan fromJsonTotal
      expect(result.totalRevenue, equals(1000000));
    });
  });
}