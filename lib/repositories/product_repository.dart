import '../models/product.dart';
import '../models/operation.dart';
import '../database/database_helper.dart';
import 'interfaces/i_product_repository.dart';

class ProductRepository implements IProductRepository {
  final DatabaseHelper _db = DatabaseHelper();

  @override
  Future<List<Product>> getAllProducts() async {
    try {
      print('🔍 ProductRepository: getAllProducts вызван');
      final products = _db.getAllProducts();
      print('🔍 ProductRepository: получено ${products.length} товаров');
      return products;
    } catch (e) {
      print('❌ ProductRepository: ошибка - $e');
      rethrow;
    }
  }

  @override
  Future<Product?> getProductById(String id) async {
    return _db.getProductById(id);
  }

  @override
  Future<Product?> findProductByArticle(String article) async {
    return _db.getProductByArticle(article);
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    if (query.isEmpty) {
      return _db.getAllProducts();
    }
    return _db.searchProducts(query);
  }

  @override
  Future<List<Product>> getProductsByCategory(String category) async {
    final all = _db.getAllProducts();
    return all.where((p) => p.category == category).toList();
  }

  @override
  Future<void> addProduct(Product product) async {
    _db.insertProduct(product);
  }

  @override
  Future<void> updateProduct(Product product) async {
    _db.updateProduct(product);
  }

  @override
  Future<void> deleteProduct(String id) async {
    _db.deleteProduct(id);
  }

  @override
  Future<void> takeProduct(String productId, String userId) async {
    final product = _db.getProductById(productId);
    if (product == null) {
      throw Exception('Товар не найден');
    }
    if (product.status == 'occupied') {
      throw Exception('Товар уже занят');
    }

    final updatedProduct = product.take(userId);
    _db.updateProduct(updatedProduct);

    final user = _db.getUserById(userId);
    final operation = Operation(
      id: 'op_${DateTime.now().millisecondsSinceEpoch}',
      productId: productId,
      userId: userId,
      userName: user?.name ?? 'Неизвестно',
      productName: product.name,
      type: 'take',
    );
    _db.insertOperation(operation);
  }

  @override
  Future<void> returnProduct(String productId) async {
    final product = _db.getProductById(productId);
    if (product == null) {
      throw Exception('Товар не найден');
    }
    if (product.status == 'free') {
      throw Exception('Товар уже свободен');
    }

    final updatedProduct = product.returnProduct();
    _db.updateProduct(updatedProduct);

    final operation = Operation(
      id: 'op_${DateTime.now().millisecondsSinceEpoch}',
      productId: productId,
      userId: product.takenBy ?? 'unknown',
      userName: 'Система',
      productName: product.name,
      type: 'return',
    );
    _db.insertOperation(operation);
  }

  @override
  Future<List<Product>> getTakenProducts() async {
    final all = _db.getAllProducts();
    return all.where((p) => p.isTaken).toList();
  }

  @override
  Future<List<Product>> getAvailableProducts() async {
    final all = _db.getAllProducts();
    return all.where((p) => p.isFree).toList();
  }
}