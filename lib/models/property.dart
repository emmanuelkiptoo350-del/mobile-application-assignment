class Property {
  final String id;
  final String landlordId;
  final String title;
  final String description;
  final String location;
  final double latitude;
  final double longitude;
  final double rentPrice;
  final int bedrooms;
  final int bathrooms;
  final List<String> amenities;
  final String status; // 'available', 'occupied'
  final List<String> images;
  final DateTime createdAt;

  Property({
    required this.id,
    required this.landlordId,
    required this.title,
    required this.description,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.rentPrice,
    required this.bedrooms,
    required this.bathrooms,
    required this.amenities,
    required this.status,
    required this.images,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'landlordId': landlordId,
      'title': title,
      'description': description,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'rentPrice': rentPrice,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'amenities': amenities,
      'status': status,
      'images': images,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Property.fromMap(Map<String, dynamic> map) {
    return Property(
      id: map['id'] ?? '',
      landlordId: map['landlordId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      rentPrice: (map['rentPrice'] ?? 0.0).toDouble(),
      bedrooms: map['bedrooms'] ?? 0,
      bathrooms: map['bathrooms'] ?? 0,
      amenities: List<String>.from(map['amenities'] ?? []),
      status: map['status'] ?? 'available',
      images: List<String>.from(map['images'] ?? []),
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
