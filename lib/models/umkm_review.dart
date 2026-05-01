class UmkmReview {
  const UmkmReview({
    required this.id,
    required this.umkmId,
    required this.userName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  final int id;
  final int umkmId;
  final String userName;
  final double rating;
  final String comment;
  final DateTime? createdAt;

  factory UmkmReview.fromMap(Map<String, dynamic> map) {
    return UmkmReview(
      id: _parseInt(map['id']),
      umkmId: _parseInt(map['umkm_id']),
      userName: (map['user_name'] ?? 'Pengguna').toString(),
      rating: _parseDouble(map['rating']),
      comment: (map['comment'] ?? '').toString(),
      createdAt: _parseDate(map['date']),
    );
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
}
