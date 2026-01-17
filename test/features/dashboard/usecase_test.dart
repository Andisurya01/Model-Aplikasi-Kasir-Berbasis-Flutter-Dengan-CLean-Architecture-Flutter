import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:project_skripsi/features/dashboard/domain/entities/revenue.dart';
import 'package:project_skripsi/features/dashboard/domain/repositories/product_repository.dart';
import 'package:project_skripsi/features/dashboard/domain/usecase/get_revenue_today_usecase.dart';

class MockProductRepositoryDashboard extends Mock implements ProductRepositoryDashboard {}

void main() {
  late GetRevenueTodayUsecase usecase;
  late MockProductRepositoryDashboard mockRepository;

  setUp(() {
    mockRepository = MockProductRepositoryDashboard();
    usecase = GetRevenueTodayUsecase(mockRepository);
  });

  group('GetRevenueTodayUsecase - White Box Testing', () {
    test('harus call repository.getRevenueToday', () async {
      // Arrange
      final mockRevenue = DashboardRevenue(total: 500000);

      when(() => mockRepository.getRevenueToday())
          .thenAnswer((_) async => mockRevenue);

      // Act
      await usecase.call();

      // Assert - White Box: Validasi dependency call
      verify(() => mockRepository.getRevenueToday()).called(1);
    });

    test('harus return DashboardRevenue dari repository', () async {
      // Arrange
      final mockRevenue = DashboardRevenue(total: 500000);

      when(() => mockRepository.getRevenueToday())
          .thenAnswer((_) async => mockRevenue);

      // Act
      final result = await usecase.call();

      // Assert - White Box: Validasi data flow (Repository → UseCase)
      expect(result, equals(mockRevenue));
      expect(result.total, equals(500000));
    });

    test('harus propagate exception dari repository', () async {
      // Arrange
      when(() => mockRepository.getRevenueToday())
          .thenThrow(Exception('Database error'));

      // Act & Assert - White Box: Validasi error propagation
      expect(
        () => usecase.call(),
        throwsException,
      );
    });
  });
}
