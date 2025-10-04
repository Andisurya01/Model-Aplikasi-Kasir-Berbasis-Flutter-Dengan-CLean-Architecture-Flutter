class CategoryEntity {
  final String id;
  final String name;
  final String description;
  final int? statusCode;
  final String? message;

  CategoryEntity({
    required this.id,
    required this.name,
    required this.description,
    this.statusCode,
    this.message,
  });
}