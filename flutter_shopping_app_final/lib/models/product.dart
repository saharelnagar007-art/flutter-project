class Product {
  final String id;
  final String title;
  final String imageUrl;
  final String price;
  final String? description;
  final double? rating;
  final int? reviewCount;

  const Product({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.description,
    this.rating,
    this.reviewCount,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      title: json['title'] as String,
      imageUrl: json['imageUrl'] as String,
      price: json['price'] as String,
      description: json['description'] as String?,
      rating: json['rating']?.toDouble(),
      reviewCount: json['reviewCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'price': price,
      'description': description,
      'rating': rating,
      'reviewCount': reviewCount,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Product(id: $id, title: $title, price: $price)';
  }
}

