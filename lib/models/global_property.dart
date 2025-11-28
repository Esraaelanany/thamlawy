class GlobalProperty {
  final String id;
  final String title;
  final String description;
  final String location;
  final String country;
  final String city;
  final double price;
  final String currency;
  final String propertyType; // 'sale' or 'rent'
  final List<String> images;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final double rating;
  final bool isFavourite;
  final bool isPopular;
  final String countryFlag;
  final String countryCode;

  GlobalProperty({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.country,
    required this.city,
    required this.price,
    required this.currency,
    required this.propertyType,
    required this.images,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.rating,
    required this.isFavourite,
    required this.isPopular,
    required this.countryFlag,
    required this.countryCode,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'country': country,
      'city': city,
      'price': price,
      'currency': currency,
      'propertyType': propertyType,
      'images': images,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'rating': rating,
      'isFavourite': isFavourite,
      'isPopular': isPopular,
      'countryFlag': countryFlag,
      'countryCode': countryCode,
    };
  }

  factory GlobalProperty.fromMap(Map<String, dynamic> map) {
    return GlobalProperty(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      country: map['country'] ?? '',
      city: map['city'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      currency: map['currency'] ?? 'USD',
      propertyType: map['propertyType'] ?? 'sale',
      images: List<String>.from(map['images'] ?? []),
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      area: (map['area'] ?? 0).toDouble(),
      rating: (map['rating'] ?? 0).toDouble(),
      isFavourite: map['isFavourite'] ?? false,
      isPopular: map['isPopular'] ?? false,
      countryFlag: map['countryFlag'] ?? '🏳️',
      countryCode: map['countryCode'] ?? '',
    );
  }
}

// Demo data for global properties
List<GlobalProperty> globalProperties = [
  // Egypt Properties
  GlobalProperty(
    id: 'egypt_1',
    title: 'شقة فاخرة في القاهرة الجديدة',
    description: 'شقة حديثة في القاهرة الجديدة مع إطلالة رائعة على المدينة. تتضمن 3 غرف نوم، 2 حمام، مطبخ مفتوح، وصالة استقبال واسعة.',
    location: 'القاهرة الجديدة، القاهرة',
    country: 'مصر',
    city: 'القاهرة',
    price: 2500000,
    currency: 'EGP',
    propertyType: 'sale',
    images: [
      'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 3,
    bathrooms: 2,
    area: 120.0,
    rating: 4.5,
    isFavourite: false,
    isPopular: true,
    countryFlag: '🇪🇬',
    countryCode: 'EG',
  ),
  
  GlobalProperty(
    id: 'egypt_2',
    title: 'فيلا في الإسكندرية',
    description: 'فيلا جميلة في الإسكندرية مع حديقة خاصة وموقف سيارات. مثالية للعائلات مع 4 غرف نوم و3 حمامات.',
    location: 'الإسكندرية، مصر',
    country: 'مصر',
    city: 'الإسكندرية',
    price: 15000,
    currency: 'EGP',
    propertyType: 'rent',
    images: [
      'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 4,
    bathrooms: 3,
    area: 200.0,
    rating: 4.7,
    isFavourite: true,
    isPopular: false,
    countryFlag: '🇪🇬',
    countryCode: 'EG',
  ),

  // Kuwait Properties
  GlobalProperty(
    id: 'kuwait_1',
    title: 'شقة في الكويت سيتي',
    description: 'شقة حديثة في قلب الكويت سيتي مع إطلالة على البحر. تتضمن 2 غرف نوم، 2 حمام، ومطبخ حديث.',
    location: 'الكويت سيتي، الكويت',
    country: 'الكويت',
    city: 'الكويت سيتي',
    price: 180000,
    currency: 'KWD',
    propertyType: 'sale',
    images: [
      'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 2,
    bathrooms: 2,
    area: 90.0,
    rating: 4.3,
    isFavourite: false,
    isPopular: true,
    countryFlag: '🇰🇼',
    countryCode: 'KW',
  ),

  GlobalProperty(
    id: 'kuwait_2',
    title: 'فيلا في الجابرية',
    description: 'فيلا فاخرة في الجابرية مع حديقة واسعة وبركة سباحة. تتضمن 5 غرف نوم و4 حمامات.',
    location: 'الجابرية، الكويت',
    country: 'الكويت',
    city: 'الجابرية',
    price: 1200,
    currency: 'KWD',
    propertyType: 'rent',
    images: [
      'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 5,
    bathrooms: 4,
    area: 300.0,
    rating: 4.8,
    isFavourite: true,
    isPopular: true,
    countryFlag: '🇰🇼',
    countryCode: 'KW',
  ),

  // Saudi Arabia Properties
  GlobalProperty(
    id: 'saudi_1',
    title: 'شقة في الرياض',
    description: 'شقة حديثة في الرياض مع إطلالة على المدينة. تتضمن 3 غرف نوم، 2 حمام، ومطبخ مفتوح.',
    location: 'الرياض، السعودية',
    country: 'السعودية',
    city: 'الرياض',
    price: 800000,
    currency: 'SAR',
    propertyType: 'sale',
    images: [
      'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 3,
    bathrooms: 2,
    area: 110.0,
    rating: 4.4,
    isFavourite: false,
    isPopular: false,
    countryFlag: '🇸🇦',
    countryCode: 'SA',
  ),

  GlobalProperty(
    id: 'saudi_2',
    title: 'فيلا في جدة',
    description: 'فيلا جميلة في جدة مع حديقة خاصة وموقف سيارات. تتضمن 4 غرف نوم و3 حمامات.',
    location: 'جدة، السعودية',
    country: 'السعودية',
    city: 'جدة',
    price: 5000,
    currency: 'SAR',
    propertyType: 'rent',
    images: [
      'https://images.unsplash.com/photo-1600607687644-c7171b42498b?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687920-4e2a09cf159d?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 4,
    bathrooms: 3,
    area: 180.0,
    rating: 4.6,
    isFavourite: true,
    isPopular: true,
    countryFlag: '🇸🇦',
    countryCode: 'SA',
  ),

  // UAE Properties (existing ones from demoProperties)
  GlobalProperty(
    id: 'uae_1',
    title: 'فيلا فاخرة في دبي مارينا',
    description: 'فيلا فاخرة مع إطلالة بحرية رائعة في دبي مارينا. تتضمن 4 غرف نوم واسعة، 3 حمامات، مطبخ حديث، وصالة استقبال فسيحة. مع حديقة خاصة وموقف سيارات.',
    location: 'دبي مارينا، دبي',
    country: 'الإمارات',
    city: 'دبي',
    price: 2500000,
    currency: 'AED',
    propertyType: 'sale',
    images: [
      'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800&h=600&fit=crop&auto=format',
      'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800&h=600&fit=crop&auto=format',
    ],
    bedrooms: 4,
    bathrooms: 3,
    area: 350.0,
    rating: 4.8,
    isFavourite: true,
    isPopular: true,
    countryFlag: '🇦🇪',
    countryCode: 'AE',
  ),
];
