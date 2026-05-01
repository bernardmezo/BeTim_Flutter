import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../database/db_helper.dart';
import '../models/umkm.dart';
import '../models/umkm_review.dart';

class AppProvider with ChangeNotifier {
  AppProvider() {
    loadInitialData();
  }

  final DBHelper _dbHelper = DBHelper();

  List<Umkm> _allUmkms = [];
  List<Umkm> _filteredUmkms = [];
  List<Umkm> _bookmarkedUmkms = [];
  List<UmkmReview> _currentReviews = [];

  String _searchQuery = '';
  String _selectedCategory = 'Semua';
  String _selectedSort = 'Relevan';
  bool _isLoading = false;
  double _referenceLatitude = -6.3705;
  double _referenceLongitude = 106.8270;

  List<Umkm> get umkms => _filteredUmkms;
  List<Umkm> get allUmkms => _allUmkms;
  List<Umkm> get bookmarkedUMKMs => _bookmarkedUmkms;
  List<UmkmReview> get currentReviews => _currentReviews;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedSort => _selectedSort;
  List<String> get sortOptions => const [
        'Relevan',
        'Rating Tertinggi',
        'Terbaru',
        'Terdekat',
      ];

  List<String> get categories {
    final allCategories =
        _allUmkms.map((umkm) => umkm.category).toSet().toList();
    allCategories.sort();
    return ['Semua', ...allCategories];
  }

  Future<void> loadInitialData() async {
    _isLoading = true;
    notifyListeners();

    final umkmRows = await _dbHelper.getUMKMs();
    _allUmkms = umkmRows.map(Umkm.fromMap).toList();
    _applyFilters();
    await loadBookmarks(notify: false);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadInitialData();
  }

  Umkm? getById(int id) {
    for (final umkm in _allUmkms) {
      if (umkm.id == id) {
        return umkm;
      }
    }
    return null;
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setCategoryFilter(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setSortOption(String sortOption) {
    _selectedSort = sortOption;
    _applyFilters();
    notifyListeners();
  }

  void setDistanceReference(
      {required double latitude, required double longitude}) {
    _referenceLatitude = latitude;
    _referenceLongitude = longitude;
    if (_selectedSort == 'Terdekat') {
      _applyFilters();
      notifyListeners();
    }
  }

  void _applyFilters() {
    final normalizedQuery = _searchQuery.trim().toLowerCase();

    _filteredUmkms = _allUmkms.where((umkm) {
      final searchable = [umkm.name, umkm.category, umkm.address, umkm.location]
          .join(' ')
          .toLowerCase();
      final matchesQuery =
          normalizedQuery.isEmpty || searchable.contains(normalizedQuery);
      final matchesCategory =
          _selectedCategory == 'Semua' || umkm.category == _selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();

    _applySort();
  }

  void _applySort() {
    switch (_selectedSort) {
      case 'Rating Tertinggi':
        _filteredUmkms.sort((a, b) => b.rating.compareTo(a.rating));
        return;
      case 'Terbaru':
        _filteredUmkms.sort((a, b) {
          final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
          return bDate.compareTo(aDate);
        });
        return;
      case 'Terdekat':
        _filteredUmkms.sort((a, b) {
          final distanceA = _distanceInKm(
            _referenceLatitude,
            _referenceLongitude,
            a.latitude,
            a.longitude,
          );
          final distanceB = _distanceInKm(
            _referenceLatitude,
            _referenceLongitude,
            b.latitude,
            b.longitude,
          );
          return distanceA.compareTo(distanceB);
        });
        return;
      default:
        _filteredUmkms.sort((a, b) {
          final featuredCompare =
              (b.isFeatured ? 1 : 0).compareTo(a.isFeatured ? 1 : 0);
          if (featuredCompare != 0) {
            return featuredCompare;
          }
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
        });
    }
  }

  double distanceToReference(Umkm umkm) {
    return _distanceInKm(
      _referenceLatitude,
      _referenceLongitude,
      umkm.latitude,
      umkm.longitude,
    );
  }

  double _distanceInKm(double lat1, double lon1, double lat2, double lon2) {
    const earthRadiusKm = 6371.0;
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);
    final sinLat = math.sin(dLat / 2);
    final sinLon = math.sin(dLon / 2);

    final a = sinLat * sinLat +
        math.cos(_degreesToRadians(lat1)) *
            math.cos(_degreesToRadians(lat2)) *
            sinLon *
            sinLon;
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusKm * c;
  }

  double _degreesToRadians(double degrees) {
    return degrees * math.pi / 180;
  }

  Future<void> registerUMKM({
    required String name,
    required String category,
    required String address,
    required String location,
    required String description,
    required String hours,
    required String priceRange,
    required String imageUrl,
    required String localImagePath,
    required String imageFileName,
    required String imageSource,
    required double latitude,
    required double longitude,
    required String ownerName,
    required String ownerPhone,
    required List<String> products,
    required List<String> tags,
    required List<String> gallery,
  }) async {
    final newUmkm = Umkm(
      id: 0,
      name: name,
      category: category,
      address: address,
      location: location,
      description: description,
      hours: hours,
      priceRange: priceRange,
      imageUrl: imageUrl,
      localImagePath: localImagePath,
      imageFileName: imageFileName,
      imageSource: imageSource,
      latitude: latitude,
      longitude: longitude,
      isFeatured: false,
      rating: 0,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      products: products,
      tags: tags,
      gallery: gallery,
      createdAt: DateTime.now(),
    );

    await _dbHelper.insertUMKM(newUmkm.toInsertMap());
    await loadInitialData();
  }

  Future<void> loadBookmarks({bool notify = true}) async {
    final rows = await _dbHelper.getBookmarks();
    _bookmarkedUmkms = rows.map(Umkm.fromMap).toList();
    if (notify) {
      notifyListeners();
    }
  }

  Future<void> toggleBookmark(int umkmId) async {
    await _dbHelper.toggleBookmark(umkmId);
    await loadBookmarks(notify: false);
    notifyListeners();
  }

  bool isBookmarked(int umkmId) {
    return _bookmarkedUmkms.any((umkm) => umkm.id == umkmId);
  }

  Future<void> loadReviews(int umkmId) async {
    final rows = await _dbHelper.getReviews(umkmId);
    _currentReviews = rows.map(UmkmReview.fromMap).toList();
    notifyListeners();
  }

  Future<void> addReview({
    required int umkmId,
    required String userName,
    required double rating,
    required String comment,
  }) async {
    final review = {
      'umkm_id': umkmId,
      'user_name': userName,
      'rating': rating,
      'comment': comment,
      'date': DateTime.now().toIso8601String(),
    };
    await _dbHelper.insertReview(review);

    final averageRating = await _dbHelper.getAverageRating(umkmId);
    await _dbHelper.updateUMKMRating(umkmId, averageRating);

    await loadInitialData();
    await loadReviews(umkmId);
  }
}
