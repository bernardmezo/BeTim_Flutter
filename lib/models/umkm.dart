import 'dart:convert';

class Umkm {
  const Umkm({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.location,
    required this.description,
    required this.hours,
    required this.priceRange,
    required this.imageUrl,
    required this.localImagePath,
    required this.imageFileName,
    required this.imageSource,
    required this.latitude,
    required this.longitude,
    required this.isFeatured,
    required this.rating,
    required this.ownerName,
    required this.ownerPhone,
    required this.products,
    required this.tags,
    required this.gallery,
    required this.createdAt,
  });

  final int id;
  final String name;
  final String category;
  final String address;
  final String location;
  final String description;
  final String hours;
  final String priceRange;
  final String imageUrl;
  final String localImagePath;
  final String imageFileName;
  final String imageSource;
  final double latitude;
  final double longitude;
  final bool isFeatured;
  final double rating;
  final String ownerName;
  final String ownerPhone;
  final List<String> products;
  final List<String> tags;
  final List<String> gallery;
  final DateTime? createdAt;

  factory Umkm.fromMap(Map<String, dynamic> map) {
    return Umkm(
      id: _parseInt(map['id']),
      name: (map['name'] ?? '').toString(),
      category: (map['category'] ?? '').toString(),
      address: (map['address'] ?? '').toString(),
      location: (map['location'] ?? map['address'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      hours: (map['hours'] ?? '').toString(),
      priceRange: (map['price_range'] ?? '').toString(),
      imageUrl: (map['image_url'] ?? '').toString(),
      localImagePath: (map['local_image_path'] ?? '').toString(),
      imageFileName: (map['image_file_name'] ?? '').toString(),
      imageSource: (map['image_source'] ?? '').toString(),
      latitude: _parseDouble(map['lat']),
      longitude: _parseDouble(map['lng']),
      isFeatured: _parseInt(map['is_featured']) == 1,
      rating: _parseDouble(map['rating']),
      ownerName: (map['owner_name'] ?? '').toString(),
      ownerPhone: (map['owner_phone'] ?? '').toString(),
      products: _decodeStringList(map['products_json']),
      tags: _decodeStringList(map['tags_json']),
      gallery: _decodeStringList(map['gallery_json']),
      createdAt: _parseDate(map['created_at']),
    );
  }

  Map<String, dynamic> toInsertMap() {
    return {
      'name': name,
      'category': category,
      'address': address,
      'location': location,
      'description': description,
      'hours': hours,
      'price_range': priceRange,
      'image_url': imageUrl,
      'local_image_path': localImagePath,
      'image_file_name': imageFileName,
      'image_source': imageSource,
      'lat': latitude,
      'lng': longitude,
      'is_featured': isFeatured ? 1 : 0,
      'rating': rating,
      'owner_name': ownerName,
      'owner_phone': ownerPhone,
      'products_json': jsonEncode(products),
      'tags_json': jsonEncode(tags),
      'gallery_json': jsonEncode(gallery),
      'created_at': createdAt?.toIso8601String(),
    };
  }

  static int _parseInt(dynamic value) {
    if (value is int) {
      return value;
    }
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _parseDouble(dynamic value) {
    if (value is double) {
      return value;
    }
    if (value is int) {
      return value.toDouble();
    }
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) {
      return null;
    }
    return DateTime.tryParse(value.toString());
  }

  static List<String> _decodeStringList(dynamic value) {
    if (value == null) {
      return const [];
    }

    try {
      final decoded = jsonDecode(value.toString());
      if (decoded is List) {
        return decoded.map((item) => item.toString()).toList();
      }
    } catch (_) {
      // Keep empty list when malformed JSON is found.
    }
    return const [];
  }
}
