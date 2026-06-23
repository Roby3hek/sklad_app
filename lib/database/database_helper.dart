import '../models/user.dart';
import '../models/product.dart';
import '../models/operation.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  // Хранилище в памяти
  final List<User> _users = [];
  final List<Product> _products = [];
  final List<Operation> _operations = [];

  Future<void> init() async {
    // Добавляем тестового администратора
    if (_users.isEmpty) {
      _users.add(User(
        id: 'admin-1',
        name: 'Администратор',
        email: 'admin@gazprommash.ru',
        passwordHash: '123456',
        role: 'admin',
      ));
    }

    // Добавляем тестовые товары
    if (_products.isEmpty) {
      _products.addAll([
        Product(
          id: 'P001',
          name: 'Труба стальная 159x6',
          description: 'Труба бесшовная, сталь 20, 12м, для магистральных газопроводов',
          article: 'ТР-159-6-20',
          unit: 'м',
          quantity: 45,
          storageLocation: 'A-3-1',
          category: 'pipelines',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Труба+159',
          qrData: 'Артикул: ТР-159-6-20\nНазвание: Труба стальная 159x6\nКатегория: Трубопроводы\nМесто: A-3-1',
        ),
        Product(
          id: 'P002',
          name: 'Отвод 90° 159x6',
          description: 'Крутоизогнутый, сталь 09Г2С, для газопроводов высокого давления',
          article: 'ОТ-159-90-09Г2С',
          unit: 'шт',
          quantity: 12,
          storageLocation: 'A-3-2',
          category: 'pipelines',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Отвод',
          qrData: 'Артикул: ОТ-159-90-09Г2С\nНазвание: Отвод 90° 159x6\nКатегория: Трубопроводы\nМесто: A-3-2',
        ),
        Product(
          id: 'A001',
          name: 'Задвижка клиновая 159',
          description: 'Стальная клиновая, ручное управление, для магистральных газопроводов',
          article: 'ЗК-159-1.6',
          unit: 'шт',
          quantity: 4,
          storageLocation: 'B-1-1',
          category: 'fittings',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Задвижка',
          qrData: 'Артикул: ЗК-159-1.6\nНазвание: Задвижка клиновая 159\nКатегория: Арматура\nМесто: B-1-1',
        ),
        Product(
          id: 'M001',
          name: 'Манометр МП-100 0-16',
          description: 'Технический манометр для контроля давления в газопроводах',
          article: 'МП-100-16',
          unit: 'шт',
          quantity: 15,
          storageLocation: 'C-1-1',
          category: 'measuring',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Манометр',
          qrData: 'Артикул: МП-100-16\nНазвание: Манометр МП-100 0-16\nКатегория: Измерения\nМесто: C-1-1',
        ),
        Product(
          id: 'F001',
          name: 'Болт М20х80 оцинк.',
          description: 'Болт с шестигранной головкой для фланцевых соединений',
          article: 'Б-М20-80-ОЦ',
          unit: 'шт',
          quantity: 150,
          storageLocation: 'D-1-1',
          category: 'fasteners',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Болт',
          qrData: 'Артикул: Б-М20-80-ОЦ\nНазвание: Болт М20х80 оцинк.\nКатегория: Крепёж\nМесто: D-1-1',
        ),
        Product(
          id: 'K001',
          name: 'Преобразователь Метран-55',
          description: 'Преобразователь давления для систем диспетчеризации газопроводов',
          article: 'М-55-Ex',
          unit: 'шт',
          quantity: 5,
          storageLocation: 'E-1-1',
          category: 'control',
          imageUrl: 'https://via.placeholder.com/300x200/cccccc/000000?text=Метран',
          qrData: 'Артикул: М-55-Ex\nНазвание: Преобразователь Метран-55\nКатегория: КИПиА\nМесто: E-1-1',
        ),
      ]);
    }
    
    print('✅ База данных инициализирована (in-memory)');
  }

  // ===== ПОЛЬЗОВАТЕЛИ =====

  void insertUser(User user) {
    _users.add(user);
  }

  User? getUserByEmail(String email) {
    try {
      return _users.firstWhere((u) => u.email == email);
    } catch (_) {
      return null;
    }
  }

  User? getUserById(String id) {
    try {
      return _users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  List<User> getAllUsers() {
    return _users;
  }

  void updateUser(User user) {
    final index = _users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      _users[index] = user;
    }
  }

  // ===== ТОВАРЫ =====

  void insertProduct(Product product) {
    _products.add(product);
  }

  List<Product> getAllProducts() {
    return _products;
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Product? getProductByArticle(String article) {
    try {
      return _products.firstWhere((p) => p.article == article);
    } catch (_) {
      return null;
    }
  }

  void updateProduct(Product product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
  }

  List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return _products.where((p) =>
      p.name.toLowerCase().contains(lowerQuery) ||
      p.description.toLowerCase().contains(lowerQuery) ||
      p.article.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  // ===== ОПЕРАЦИИ =====

  void insertOperation(Operation operation) {
    _operations.add(operation);
  }

  List<Operation> getOperationsForProduct(String productId) {
    return _operations
        .where((o) => o.productId == productId)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  List<Operation> getAllOperations() {
    final list = List<Operation>.from(_operations);
    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return list;
  }

  List<Operation> getOperationsByUser(String userId) {
    return _operations
        .where((o) => o.userId == userId)
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  // ===== ОЧИСТКА =====

  void clearAllData() {
    _users.clear();
    _products.clear();
    _operations.clear();
  }
}