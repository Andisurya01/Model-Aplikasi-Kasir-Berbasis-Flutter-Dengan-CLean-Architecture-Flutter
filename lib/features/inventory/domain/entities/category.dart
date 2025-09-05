class CategoryInventory {
  final String id;
  final String name;

  CategoryInventory({required this.id, required this.name});

  factory CategoryInventory.fromJson(Map<String, dynamic> json) {
    return CategoryInventory(
      id: json['id'],
      name: json['name'],
    );
  }
}