class Property {
  final String id;
  final String title;
  final String description;
  final String location;
  final double price;
  final String currency;
  final PropertyMode mode;
  final String imageUrl;
  final String userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.price,
    required this.currency,
    required this.mode,
    required this.imageUrl,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert Property to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'price': price,
      'currency': currency,
      'mode': mode.toString().split('.').last,
      'imageUrl': imageUrl,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Create Property from Map (from Firestore)
  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      currency: map['currency'] ?? 'USD',
      mode: PropertyMode.values.firstWhere(
        (e) => e.toString().split('.').last == map['mode'],
        orElse: () => PropertyMode.sale,
      ),
      imageUrl: map['imageUrl'] ?? '',
      userId: map['userId'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(map['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  // Copy with method for updates
  Property copyWith({
    String? id,
    String? title,
    String? description,
    String? location,
    double? price,
    String? currency,
    PropertyMode? mode,
    String? imageUrl,
    String? userId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Property(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      mode: mode ?? this.mode,
      imageUrl: imageUrl ?? this.imageUrl,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Property(id: $id, title: $title, location: $location, price: $price, mode: $mode)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Property && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

enum PropertyMode {
  sale,
  rent,
}

extension PropertyModeExtension on PropertyMode {
  String get displayName {
    switch (this) {
      case PropertyMode.sale:
        return 'للبيع';
      case PropertyMode.rent:
        return 'للإيجار';
    }
  }

  String get englishName {
    switch (this) {
      case PropertyMode.sale:
        return 'Sale';
      case PropertyMode.rent:
        return 'Rent';
    }
  }
}
