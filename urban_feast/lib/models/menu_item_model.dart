class MenuItem {
  final String id;
  final String restaurantId;
  final String name;
  final double price;
  final String image;
  final String description;
  final bool isVeg;
  final String category;

  MenuItem({
    required this.id,
    required this.restaurantId,
    required this.name,
    required this.price,
    required this.image,
    this.description = '',
    this.isVeg = true,
    this.category = 'Recommended',
  });

  factory MenuItem.fromMap(Map<String, dynamic> map, String id) {
    return MenuItem(
      id: id,
      restaurantId: map['restaurantId'] ?? '',
      name: map['name'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      image: map['image'] ?? '',
      description: map['description'] ?? '',
      isVeg: map['isVeg'] ?? true,
      category: map['category'] ?? 'Recommended',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'restaurantId': restaurantId,
      'name': name,
      'price': price,
      'image': image,
      'description': description,
      'isVeg': isVeg,
      'category': category,
    };
  }
}
