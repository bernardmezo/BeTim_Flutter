import 'dart:async';
import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'betim_app.db');
    return await openDatabase(
      path,
      version: 5,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE umkm (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        category TEXT,
        address TEXT,
        location TEXT,
        description TEXT,
        hours TEXT,
        price_range TEXT,
        image_url TEXT,
        local_image_path TEXT,
        image_file_name TEXT,
        image_source TEXT,
        lat REAL,
        lng REAL,
        is_featured INTEGER DEFAULT 0,
        rating REAL DEFAULT 0.0,
        owner_name TEXT,
        owner_phone TEXT,
        products_json TEXT,
        tags_json TEXT,
        gallery_json TEXT,
        created_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE reviews (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        umkm_id INTEGER,
        user_name TEXT,
        rating REAL,
        comment TEXT,
        date TEXT,
        FOREIGN KEY (umkm_id) REFERENCES umkm (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        umkm_id INTEGER,
        FOREIGN KEY (umkm_id) REFERENCES umkm (id) ON DELETE CASCADE
      )
    ''');

    await _seedBackupData(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _addColumnIfMissing(db, 'umkm', 'location', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'owner_name', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'owner_phone', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'products_json', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'gallery_json', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'created_at', 'TEXT');
      await db.execute(
          'UPDATE umkm SET location = address WHERE location IS NULL OR location = ""');
    }

    if (oldVersion < 3) {
      await _addColumnIfMissing(db, 'umkm', 'local_image_path', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'image_file_name', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'image_source', 'TEXT');
      await db.execute(
          "UPDATE umkm SET image_source = 'remote' WHERE image_source IS NULL OR image_source = ''");
    }

    if (oldVersion < 4) {
      await db.delete('bookmarks');
      await db.delete('reviews');
      await db.delete('umkm');
      await _seedBackupData(db);
    }

    if (oldVersion < 5) {
      await _addColumnIfMissing(db, 'umkm', 'price_range', 'TEXT');
      await _addColumnIfMissing(db, 'umkm', 'tags_json', 'TEXT');
      await db.execute(
          "UPDATE umkm SET price_range = '' WHERE price_range IS NULL");
      await db.execute(
          "UPDATE umkm SET tags_json = '[]' WHERE tags_json IS NULL OR tags_json = ''");
      await db.execute('UPDATE umkm SET rating = COALESCE(rating, 0.0)');
    }
  }

  Future<void> _addColumnIfMissing(
    Database db,
    String table,
    String column,
    String type,
  ) async {
    final tableInfo = await db.rawQuery('PRAGMA table_info($table)');
    final hasColumn = tableInfo.any((row) => row['name'] == column);
    if (!hasColumn) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $type');
    }
  }

  Future<void> _seedBackupData(Database db) async {
    final initialUMKMs = <Map<String, dynamic>>[
      _seedBusiness(
        name: 'Kedai Bang Udin',
        category: 'Makanan',
        address: 'Beji Timur, Kecamatan Beji, Kota Depok, Jawa Barat',
        location: 'Beji Timur, Depok',
        description:
            'Kedai UMKM yang menyediakan berbagai pilihan menu makanan berkualitas dan harga terjangkau.',
        hours: '08:00 - 20:00',
        priceRange: '13K–15K',
        imageUrl: _placeholderImage('kedai-bang-udin'),
        lat: -6.3743420374426645,
        lng: 106.82523734353822,
        isFeatured: true,
        rating: 3.6,
        ownerName: 'Kedai Bang Udin',
        ownerPhone: '085695066286',
        products: ['Paket 15K', 'Menu Rumahan', 'Minuman Segar'],
        tags: ['Halal', 'Murah', 'Makanan', 'Minuman'],
        gallery: [
          _placeholderImage('kedai-bang-udin', index: 1),
          _placeholderImage('kedai-bang-udin', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Warteg Arfan',
        category: 'Makanan',
        address: 'Jl. Ridwan Rais No.53, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description: 'Kedai UMKM dengan menu makanan rumahan khas warteg.',
        hours: '07:00 - 18:00',
        priceRange: '10K–20K',
        imageUrl: _placeholderImage('warteg-arfan'),
        lat: -6.374628592247935,
        lng: 106.82519845150861,
        isFeatured: false,
        rating: 2.8,
        ownerName: 'Arfan',
        ownerPhone: '',
        products: ['Nasi Rames', 'Lauk Harian', 'Minuman'],
        tags: ['Halal', 'Murah', 'Makanan', 'Minuman'],
        gallery: [_placeholderImage('warteg-arfan', index: 1)],
      ),
      _seedBusiness(
        name: 'Fotocopy SAE',
        category: 'Jasa',
        address: 'Beji Timur, Kecamatan Beji, Kota Depok, Jawa Barat',
        location: 'Beji Timur, Depok',
        description:
            'UMKM jasa yang menyediakan layanan printing, fotocopy, ATK, dan kebutuhan dokumen.',
        hours: '09:00 - 21:00',
        priceRange: '',
        imageUrl: _placeholderImage('fotocopy-sae'),
        lat: -6.3747185570974105,
        lng: 106.8251950987431,
        isFeatured: false,
        rating: 2.5,
        ownerName: 'SAE',
        ownerPhone: '',
        products: ['Fotocopy', 'Printing', 'ATK'],
        tags: ['Murah', 'Lengkap', 'Fotokopi'],
        gallery: [_placeholderImage('fotocopy-sae', index: 1)],
      ),
      _seedBusiness(
        name: 'Satria Steam Motor & Helmet',
        category: 'Jasa',
        address: 'Jl. Ridwan Rais No.54, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Jasa steam motor dan helm dengan hasil bersih, wangi, dan cepat.',
        hours: '08:00 - 17:00',
        priceRange: 'Mulai dari 15K',
        imageUrl: _placeholderImage('satria-steam-motor-helmet'),
        lat: -6.381364061884838,
        lng: 106.82345193752921,
        isFeatured: true,
        rating: 3.7,
        ownerName: 'Satria',
        ownerPhone: '087880125151',
        products: ['Steam Motor', 'Cuci Helm', 'Jasa Kebersihan'],
        tags: ['Steam Motor', 'Cuci Helm', 'Jasa Kebersihan'],
        gallery: [
          _placeholderImage('satria-steam-motor-helmet', index: 1),
          _placeholderImage('satria-steam-motor-helmet', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Mostly Coffee',
        category: 'Minuman',
        address: 'Jl. Taufiqurrahman No.57A, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Kafe modern dan nyaman untuk WFC, menyediakan kopi dan makanan ringan.',
        hours: '10:00 - 22:00',
        priceRange: '25K–50K',
        imageUrl: _placeholderImage('mostly-coffee'),
        lat: -6.377275327812124,
        lng: 106.82306532175484,
        isFeatured: false,
        rating: 2.8,
        ownerName: 'Mostly Coffee',
        ownerPhone: '',
        products: ['Kopi', 'Kafe', 'WFC'],
        tags: ['Kopi', 'Kafe', 'WFC'],
        gallery: [
          _placeholderImage('mostly-coffee', index: 1),
          _placeholderImage('mostly-coffee', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Palas Kopi',
        category: 'Minuman',
        address: 'Jl. Pala No.2, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Coffee shop modern dengan area outdoor asri dan minuman kopi susu khas.',
        hours: '09:00 - 21:00',
        priceRange: '15K–26K',
        imageUrl: _placeholderImage('palas-kopi'),
        lat: -6.3772095695895,
        lng: 106.82687464080433,
        isFeatured: true,
        rating: 3.7,
        ownerName: 'Palas Kopi',
        ownerPhone: '081342190403',
        products: ['Kopi Susu', 'Latte', 'Matcha'],
        tags: ['Coffee Shop', 'Kopi Susu', 'Tempat Nongkrong'],
        gallery: [
          _placeholderImage('palas-kopi', index: 1),
          _placeholderImage('palas-kopi', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Labodine Olahan Singkong Beku',
        category: 'Makanan',
        address: 'Jl. Ridwan Rais No.141, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description: 'Kedai UMKM yang berspesialisasi dalam olahan singkong.',
        hours: '09:00 - 17:00',
        priceRange: '',
        imageUrl: _placeholderImage('labodine-singkong-beku'),
        lat: -6.3747032297558475,
        lng: 106.82535066686242,
        isFeatured: true,
        rating: 3.7,
        ownerName: 'Labodine',
        ownerPhone: '',
        products: ['Singkong Keju Beku', 'Olahan Singkong'],
        tags: ['Enak', 'Makanan'],
        gallery: [_placeholderImage('labodine-singkong-beku', index: 1)],
      ),
      _seedBusiness(
        name: 'Soto Solo Bu De Ross',
        category: 'Makanan',
        address: 'Jl. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description: 'Warung soto solo dengan harga terjangkau.',
        hours: '07:00 - 15:00',
        priceRange: '',
        imageUrl: _placeholderImage('soto-solo-bu-de-ross'),
        lat: -6.375091078047237,
        lng: 106.82517565272418,
        isFeatured: false,
        rating: 3.3,
        ownerName: 'Bu De Ross',
        ownerPhone: '',
        products: ['Soto Ayam', 'Soto Solo'],
        tags: ['Halal', 'Murah'],
        gallery: [_placeholderImage('soto-solo-bu-de-ross', index: 1)],
      ),
      _seedBusiness(
        name: 'Bakmi Beji 88',
        category: 'Makanan',
        address: 'Jl. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Restoran mie & bakmi dengan variasi topping seperti ayam kecap, bakso, pangsit.',
        hours: '10:00 - 20:00',
        priceRange: '',
        imageUrl: _placeholderImage('bakmi-beji-88'),
        lat: -6.383441586901257,
        lng: 106.82154989116592,
        isFeatured: false,
        rating: 2.7,
        ownerName: 'Bakmi Beji 88',
        ownerPhone: '',
        products: ['Bakmi Ayam', 'Bakmi Bakso', 'Pangsit'],
        tags: ['Bakmi', 'Mie Ayam'],
        gallery: [
          _placeholderImage('bakmi-beji-88', index: 1),
          _placeholderImage('bakmi-beji-88', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Tempe Mendoan dan Pecel Sayur',
        category: 'Makanan',
        address: 'Jl. Ridwan Rais Rt 01/02 Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Usaha kuliner tradisional yang menjual pecel sayur, gorengan, dan bubur tradisional.',
        hours: '14:00 - 21:00',
        priceRange: '',
        imageUrl: _placeholderImage('tempe-mendoan-dan-pecel-sayur'),
        lat: -6.378081762791047,
        lng: 106.82498415721712,
        isFeatured: false,
        rating: 2.5,
        ownerName: 'Tempe Mendoan',
        ownerPhone: '',
        products: ['Tempe Mendoan', 'Pecel Sayur'],
        tags: ['Pecel', 'Gorengan'],
        gallery: [_placeholderImage('tempe-mendoan-dan-pecel-sayur', index: 1)],
      ),
      _seedBusiness(
        name: 'Kost Pondok Ismata Putri',
        category: 'Jasa',
        address: 'Beji, Kota Depok, Jawa Barat',
        location: 'Beji, Depok',
        description:
            'Kost khusus putri di Beji dengan fasilitas lengkap seperti WiFi dan AC.',
        hours: '09:00 - 17:00',
        priceRange: '',
        imageUrl: _placeholderImage('kost-pondok-ismata-putri'),
        lat: -6.374648856125557,
        lng: 106.8256544936941,
        isFeatured: false,
        rating: 3.5,
        ownerName: 'Pondok Ismata',
        ownerPhone: '',
        products: ['Kost Putri', 'WiFi', 'AC'],
        tags: ['Kost Putri', 'Beji'],
        gallery: [_placeholderImage('kost-pondok-ismata-putri', index: 1)],
      ),
      _seedBusiness(
        name: 'Warung Bakso Tonjok Mas GP',
        category: 'Makanan',
        address: 'Jl. H. M. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description: 'Warung bakso urat dan mie ayam dengan cita rasa khas.',
        hours: '10:00 - 21:00',
        priceRange: '',
        imageUrl: _placeholderImage('warung-bakso-tonjok-mas-gp'),
        lat: -6.375192534849486,
        lng: 106.82435625472287,
        isFeatured: false,
        rating: 3.0,
        ownerName: 'Mas GP',
        ownerPhone: '',
        products: ['Bakso Urat', 'Mie Ayam Bakso'],
        tags: ['Bakso', 'Mie Ayam'],
        gallery: [_placeholderImage('warung-bakso-tonjok-mas-gp', index: 1)],
      ),
      _seedBusiness(
        name: 'Warung Ibu Rum, Nasi Uduk',
        category: 'Makanan',
        address: 'Jl. H. M. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Warung kaki lima legendaris yang menyajikan nasi uduk dan lauk ayam goreng/lele.',
        hours: '17:00 - 23:00',
        priceRange: '',
        imageUrl: _placeholderImage('warung-ibu-rum-nasi-uduk'),
        lat: -6.375714431506244,
        lng: 106.82185780402669,
        isFeatured: false,
        rating: 3.3,
        ownerName: 'Ibu Rum',
        ownerPhone: '',
        products: ['Nasi Uduk', 'Ayam Goreng', 'Lele Goreng'],
        tags: ['Nasi Uduk', 'Ayam Goreng'],
        gallery: [
          _placeholderImage('warung-ibu-rum-nasi-uduk', index: 1),
          _placeholderImage('warung-ibu-rum-nasi-uduk', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Toko Nopal',
        category: 'Jasa',
        address: 'Jl. Karya Pemuda, RT.03/RW.04, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'UMKM toko kelontong yang menjual kebutuhan pokok dan harian.',
        hours: '07:00 - 21:00',
        priceRange: '',
        imageUrl: _placeholderImage('toko-nopal'),
        lat: -6.379965633919343,
        lng: 106.82288041011837,
        isFeatured: false,
        rating: 3.3,
        ownerName: 'Nopal',
        ownerPhone: '',
        products: ['Sembako', 'Kebutuhan Harian'],
        tags: ['Warung', 'Sembako'],
        gallery: [_placeholderImage('toko-nopal', index: 1)],
      ),
      _seedBusiness(
        name: 'Seblak Kabita Beji',
        category: 'Makanan',
        address: 'Jl. Kedasian, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Warkop jajanan kekinian populer dengan menu seblak dan pancong lumer.',
        hours: '14:00 - 22:00',
        priceRange: '',
        imageUrl: _placeholderImage('seblak-kabita-beji'),
        lat: -6.377104438736256,
        lng: 106.82385480445738,
        isFeatured: false,
        rating: 3.4,
        ownerName: 'Kabita Beji',
        ownerPhone: '',
        products: ['Seblak Komplit', 'Pancong Lumer'],
        tags: ['Seblak', 'Pancong'],
        gallery: [_placeholderImage('seblak-kabita-beji', index: 1)],
      ),
      _seedBusiness(
        name: 'Es Kuwut Bang Jon',
        category: 'Minuman',
        address: 'Jl. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Kedai minuman kaki lima yang menjual Es Kuwut segar khas Bali.',
        hours: '10:00 - 20:00',
        priceRange: '',
        imageUrl: _placeholderImage('es-kuwut-bang-jon'),
        lat: -6.37812735720724,
        lng: 106.82495798313288,
        isFeatured: false,
        rating: 3.3,
        ownerName: 'Bang Jon',
        ownerPhone: '',
        products: ['Es Kuwut', 'Minuman Segar'],
        tags: ['Es Kuwut', 'Minuman Segar'],
        gallery: [
          _placeholderImage('es-kuwut-bang-jon', index: 1),
          _placeholderImage('es-kuwut-bang-jon', index: 2)
        ],
      ),
      _seedBusiness(
        name: 'Pondok Steak & Shake (Ridwan Rais)',
        category: 'Makanan',
        address: 'Jl. H. M. Ridwan Rais, Beji Timur, Depok',
        location: 'Beji Timur, Depok',
        description:
            'Usaha kuliner menyajikan hidangan steak, ayam katsu, dan milkshake terjangkau.',
        hours: '11:00 - 22:00',
        priceRange: '25K–50K',
        imageUrl: _placeholderImage('pondok-steak-dan-shake'),
        lat: -6.376316979633574,
        lng: 106.8252946263333,
        isFeatured: true,
        rating: 4.2,
        ownerName: 'Ridwan Rais',
        ownerPhone: '',
        products: ['Chicken Steak', 'Beef Steak', 'Milkshake'],
        tags: ['Steak', 'Cepat Saji'],
        gallery: [
          _placeholderImage('pondok-steak-dan-shake', index: 1),
          _placeholderImage('pondok-steak-dan-shake', index: 2)
        ],
      ),
    ];

    for (final umkm in initialUMKMs) {
      await db.insert('umkm', umkm);
    }
  }

  Map<String, dynamic> _seedBusiness({
    required String name,
    required String category,
    required String address,
    required String location,
    required String description,
    required String hours,
    required String priceRange,
    required String imageUrl,
    required double lat,
    required double lng,
    required bool isFeatured,
    required double rating,
    required String ownerName,
    required String ownerPhone,
    required List<String> products,
    required List<String> tags,
    required List<String> gallery,
  }) {
    return {
      'name': name,
      'category': category,
      'address': address,
      'location': location,
      'description': description,
      'hours': hours,
      'price_range': priceRange,
      'image_url': imageUrl,
      'local_image_path': '',
      'image_file_name':
          '${name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}.jpg',
      'image_source': 'remote',
      'lat': lat,
      'lng': lng,
      'is_featured': isFeatured ? 1 : 0,
      'rating': rating,
      'owner_name': ownerName,
      'owner_phone': ownerPhone,
      'products_json': jsonEncode(products),
      'tags_json': jsonEncode(tags),
      'gallery_json': jsonEncode(gallery),
      'created_at': DateTime.now().toIso8601String(),
    };
  }

  String _placeholderImage(String slug, {int index = 0}) {
    final suffix = index == 0 ? '' : '-$index';
    return 'https://placehold.co/1200x800/0f766e/ffffff?text=${Uri.encodeComponent(slug)}$suffix';
  }

  // UMKMs
  Future<List<Map<String, dynamic>>> getUMKMs() async {
    Database db = await database;
    return await db.query('umkm', orderBy: 'is_featured DESC, name ASC');
  }

  Future<Map<String, dynamic>?> getUMKMById(int id) async {
    Database db = await database;
    final rows =
        await db.query('umkm', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) {
      return null;
    }
    return rows.first;
  }

  Future<int> insertUMKM(Map<String, dynamic> umkm) async {
    Database db = await database;
    return await db.insert('umkm', umkm);
  }

  // Reviews
  Future<List<Map<String, dynamic>>> getReviews(int umkmId) async {
    Database db = await database;
    return await db.query('reviews',
        where: 'umkm_id = ?', whereArgs: [umkmId], orderBy: 'id DESC');
  }

  Future<int> insertReview(Map<String, dynamic> review) async {
    Database db = await database;
    return await db.insert('reviews', review);
  }

  Future<double> getAverageRating(int umkmId) async {
    Database db = await database;
    final result = await db.rawQuery(
      'SELECT AVG(rating) as avg_rating FROM reviews WHERE umkm_id = ?',
      [umkmId],
    );
    if (result.isEmpty || result.first['avg_rating'] == null) {
      return 0;
    }
    final value = result.first['avg_rating'];
    if (value is double) {
      return value;
    }
    if (value is int) {
      return value.toDouble();
    }
    return double.tryParse(value.toString()) ?? 0;
  }

  Future<void> updateUMKMRating(int umkmId, double rating) async {
    Database db = await database;
    await db.update(
      'umkm',
      {'rating': rating},
      where: 'id = ?',
      whereArgs: [umkmId],
    );
  }

  // Bookmarks
  Future<List<Map<String, dynamic>>> getBookmarks() async {
    Database db = await database;
    return await db.rawQuery('''
      SELECT umkm.* FROM umkm
      INNER JOIN bookmarks ON umkm.id = bookmarks.umkm_id
    ''');
  }

  Future<bool> isBookmarked(int umkmId) async {
    Database db = await database;
    var res =
        await db.query('bookmarks', where: 'umkm_id = ?', whereArgs: [umkmId]);
    return res.isNotEmpty;
  }

  Future<void> toggleBookmark(int umkmId) async {
    Database db = await database;
    bool exists = await isBookmarked(umkmId);
    if (exists) {
      await db.delete('bookmarks', where: 'umkm_id = ?', whereArgs: [umkmId]);
    } else {
      await db.insert('bookmarks', {'umkm_id': umkmId});
    }
  }
}
