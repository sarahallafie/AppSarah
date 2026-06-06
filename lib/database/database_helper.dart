import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_model.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('furniture_v2.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    
    // تم رفع الإصدار إلى 2 وإضافة خاصية onUpgrade لتحديث البيانات فوراً
    return await openDatabase(
      path, 
      version: 2, 
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // حذف الجداول القديمة لإعادة بنائها بالبيانات الجديدة كاملة
          await db.execute('DROP TABLE IF EXISTS favorites');
          await db.execute('DROP TABLE IF EXISTS orders');
          await db.execute('DROP TABLE IF EXISTS products');
          await db.execute('DROP TABLE IF EXISTS users');
          
          // إعادة استدعاء دالة الإنشاء لضخ المنتجات الجديدة
          await _createDB(db, newVersion);
        }
      },
    );
  }

  Future _createDB(Database db, int version) async {
    // 1. إنشاء جدول المستخدمين
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        password TEXT NOT NULL,
        role TEXT NOT NULL
      )
    ''');

    // 2. إنشاء جدول المنتجات
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        oldPrice REAL NOT NULL,
        image TEXT NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    // 3. إنشاء جدول الطلبات
    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        productId INTEGER NOT NULL,
        quantity INTEGER NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id),
        FOREIGN KEY (productId) REFERENCES products (id)
      )
    ''');

    // 4. إنشاء جدول المفضلة
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER NOT NULL,
        productId INTEGER NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id),
        FOREIGN KEY (productId) REFERENCES products (id)
      )
    ''');

    // ---- ضخ حسابات التجربة الافتراضية ----
    await db.insert('users', {
      'username': 'admin',
      'password': '123',
      'role': 'admin',
    });
    await db.insert('users', {
      'username': 'user',
      'password': '123',
      'role': 'user',
    });

    
    
    // ==================== قسم المقاعد (Chairs) ====================
    await db.insert('products', {
      'name': 'Nordic Wing Chair',
      'price': 185.00,
      'oldPrice': 240.00,
      'image': 'assets/images/1.png',
      'description': 'A classic Scandinavian-style wing chair featuring durable solid wood legs and high-density foam cushioning. Perfect for creating a cozy reading corner in your living room or office.',
      'category': 'Chair',
    });
    await db.insert('products', {
      'name': 'Natuzze Luxury Armchair',
      'price': 210.00,
      'oldPrice': 290.00,
      'image': 'assets/images/2.png',
      'description': 'Ergonomically designed single armchair upholstered in premium velvet fabric. Offers superior lumbar support and adding an elegant, sophisticated touch to any modern interior space.',
      'category': 'Chair',
    });

    // ==================== قسم الكنب (Sofas) ====================
    await db.insert('products', {
      'name': 'Minimalist 3-Seater Sofa',
      'price': 649.00,
      'oldPrice': 799.00,
      'image': 'assets/images/6.png',
      'description': 'A spacious and minimalist three-seater sofa crafted with a sturdy hardwood frame and breathable linen fabric. Ideal for contemporary living spaces and family gatherings.',
      'category': 'Sofa',
    });
    await db.insert('products', {
      'name': 'Modern Chesterfield Sofa XL',
      'price': 899.00,
      'oldPrice': 1100.00,
      'image': 'assets/images/4.png',
      'description': 'An extra-large luxury sofa combining deep button tufting with sleek modern lines. Upholstered in premium, easy-to-clean fabric to ensure long-lasting durability and absolute comfort.',
      'category': 'Sofa',
    });
    await db.insert('products', {
      'name': 'Cloud Velvet Soft Sofa',
      'price': 450.00,
      'oldPrice': 550.00,
      'image': 'assets/images/3.png',
      'description': 'Experience ultimate relaxation with this ultra-soft, cloud-like compact sofa. Features double-layered plush cushions and a rich texture that blends beautifully into bedrooms or small apartments.',
      'category': 'Sofa',
    });

    // ==================== قسم الأسرة (Beds) ====================
    await db.insert('products', {
      'name': 'Royal Queen Bed Frame',
      'price': 1250.00,
      'oldPrice': 1500.00,
      'image': 'assets/images/queen_bed.png',
      'description': 'A premium queen-sized bed frame featuring an elegantly tufted tall headboard. Built with a heavy-duty wooden slat system that supports your mattress perfectly without needing a box spring.',
      'category': 'Bed',
    });
    await db.insert('products', {
      'name': 'Urban Single Bed V1',
      'price': 480.00,
      'oldPrice': 600.00,
      'image': 'assets/images/single_bed_1.png',
      'description': 'A sleek, space-saving single bed crafted from reinforced metal and timber. Designed specially for children\'s rooms, guest bedrooms, or cozy studio apartments.',
      'category': 'Bed',
    });
    await db.insert('products', {
      'name': 'Classic Wooden Single Bed',
      'price': 550.00,
      'oldPrice': 680.00,
      'image': 'assets/images/single_bed.png',
      'description': 'A timeless single bed frame built entirely from natural solid pine wood. Features a warm oak finish and clean lines that complement both traditional and modern bedroom decors.',
      'category': 'Bed',
    });

    // ==================== قسم الطاولات (Tables) ====================
    await db.insert('products', {
      'name': 'Luxury 6-Seater Dining Table',
      'price': 520.00,
      'oldPrice': 690.00,
      'image': 'assets/images/dining_table_1.png',
      'description': 'A grand dining table that comfortably accommodates up to six people. Crafted from premium walnut wood with a scratch-resistant finish, making it the perfect centerpiece for family dinners.',
      'category': 'Table',
    });
    await db.insert('products', {
      'name': 'Rustic Oak Coffee Table',
      'price': 240.00,
      'oldPrice': 320.00,
      'image': 'assets/images/dining_table_2.png',
      'description': 'A beautifully textured rustic coffee table featuring an additional bottom shelf for storage. Built with solid wood and a matte protective coating to preserve its natural organic grain.',
      'category': 'Table',
    });
    await db.insert('products', {
      'name': 'Modern Minimalist Dining Table',
      'price': 410.00,
      'oldPrice': 530.00,
      'image': 'assets/images/dining_table_3.png',
      'description': 'A sleek, industrial-inspired dining table featuring a smooth oak finish wooden top supported by stable black powder-coated steel legs. Perfect for daily dining and light office work.',
      'category': 'Table',
    });
  }

  // ---- دوال الحسابات والتحقق ----
  Future<UserModel?> login(String username, String password) async {
    final db = await instance.database;
    final maps = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [username, password],
    );
    if (maps.isNotEmpty) return UserModel.fromMap(maps.first);
    return null;
  }

  Future<int> register(UserModel user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  // ---- دوال التحكم بالمنتجات ----
  Future<List<ProductModel>> getAllProducts() async {
    final db = await instance.database;
    final result = await db.query('products');
    return result.map((json) => ProductModel.fromMap(json)).toList();
  }

  Future<int> addProduct(ProductModel product) async {
    final db = await instance.database;
    return await db.insert('products', product.toMap());
  }

  Future<int> updateProduct(ProductModel product) async {
    final db = await instance.database;
    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await instance.database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // ---- دوال التحكم بالطلبات ----
  Future<int> addOrder(OrderModel order) async {
    final db = await instance.database;
    return await db.insert('orders', order.toMap());
  }

  Future<List<OrderModel>> getUserOrders(int userId) async {
    final db = await instance.database;
    final result = await db.rawQuery(
      '''
      SELECT orders.*, products.name as productName, products.price as productPrice 
      FROM orders 
      JOIN products ON orders.productId = products.id 
      WHERE orders.userId = ?
    ''',
      [userId],
    );
    return result.map((json) => OrderModel.fromMap(json)).toList();
  }

  Future<List<OrderModel>> getAllOrders() async {
    final db = await instance.database;
    final result = await db.rawQuery('''
      SELECT orders.*, products.name as productName, products.price as productPrice 
      FROM orders 
      JOIN products ON orders.productId = products.id
    ''');
    return result.map((json) => OrderModel.fromMap(json)).toList();
  }

  // ---- دوال التحكم بالمفضلة ----
  Future<int> toggleFavorite(int userId, int productId) async {
    final db = await instance.database;
    final existing = await db.query(
      'favorites',
      where: 'userId = ? AND productId = ?',
      whereArgs: [userId, productId],
    );
    if (existing.isNotEmpty) {
      return await db.delete(
        'favorites',
        where: 'userId = ? AND productId = ?',
        whereArgs: [userId, productId],
      );
    } else {
      return await db.insert('favorites', {
        'userId': userId,
        'productId': productId,
      });
    }
  }

  Future<bool> isFavorite(int userId, int productId) async {
    final db = await instance.database;
    final result = await db.query(
      'favorites',
      where: 'userId = ? AND productId = ?',
      whereArgs: [userId, productId],
    );
    return result.isNotEmpty;
  }

  Future<List<ProductModel>> getFavoriteProducts(int userId) async {
    final db = await instance.database;
    final result = await db.rawQuery(
      '''
      SELECT products.* FROM products 
      JOIN favorites ON products.id = favorites.productId 
      WHERE favorites.userId = ?
    ''',
      [userId],
    );
    return result.map((json) => ProductModel.fromMap(json)).toList();
  }
}