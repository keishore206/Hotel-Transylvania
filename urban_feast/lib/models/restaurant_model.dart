class Restaurant {
  final String id;
  final String name;
  final String image;
  final double rating;
  final String cuisine;
  final String distance;
  final String deliveryFee;
  final String deliveryTime;

  Restaurant({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.cuisine,
    this.distance = '',
    this.deliveryFee = '',
    this.deliveryTime = '12:35 PM – 2:00 PM',
  });

  factory Restaurant.fromMap(Map<String, dynamic> map, String id) {
    return Restaurant(
      id: id,
      name: map['name'] ?? '',
      image: map['image'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      cuisine: map['cuisine'] ?? '',
      distance: map['distance'] ?? '',
      deliveryFee: map['deliveryFee'] ?? '',
      deliveryTime: map['deliveryTime'] ?? '12:35 PM – 2:00 PM',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'rating': rating,
      'cuisine': cuisine,
      'distance': distance,
      'deliveryFee': deliveryFee,
      'deliveryTime': deliveryTime,
    };
  }
}
