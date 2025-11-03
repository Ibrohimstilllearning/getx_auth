class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String createdAt;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      price: _parsePrice(json['price']),
      description: json['description'] ?? '',
      createdAt: json['createdAt'] ?? '',
    );
  }

  //Helper untuk parse price dari berbagai tipe (String, int, double)

  static double _parsePrice(dynamic price) {
    if (price is String) {
      return double.parse(price);
    } else if (price is int) {
      return price.toDouble();
    } else if (price is double) {
      return price;
    } else {
      return 0.0;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id' : id,
      'name' : name,
      'price' : price,
      'description' : description,
      'created_at' : createdAt
    };
  }
}
