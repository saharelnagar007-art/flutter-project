class Offer {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime? validUntil;
  final String? discountPercentage;

  const Offer({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.validUntil,
    this.discountPercentage,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      validUntil: json['validUntil'] != null 
          ? DateTime.parse(json['validUntil'] as String)
          : null,
      discountPercentage: json['discountPercentage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'validUntil': validUntil?.toIso8601String(),
      'discountPercentage': discountPercentage,
    };
  }

  bool get isValid {
    if (validUntil == null) return true;
    return DateTime.now().isBefore(validUntil!);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Offer && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Offer(id: $id, title: $title, description: $description)';
  }
}

