class AppUser {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String address;

  AppUser({
    required this.userId,
    required this.name,
    required this.email,
    this.phone = '',
    this.address = 'Madagadipet, Puducherry',
  });

  factory AppUser.fromMap(Map<String, dynamic> map, String id) {
    return AppUser(
      userId: id,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      address: map['address'] ?? 'Madagadipet, Puducherry',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'address': address,
    };
  }
}
