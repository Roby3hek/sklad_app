import '../models/product.dart';
import '../repositories/interfaces/i_product_repository.dart';

class ProductService {
  final IProductRepository _repository;

  ProductService({required IProductRepository repository})
      : _repository = repository;

  Future<List<Product>> getAllProducts() async {
    try {
      print('🔍 ProductService: getAllProducts вызван');
      final products = await _repository.getAllProducts();
      print('🔍 ProductService: получено ${products.length} товаров');
      return products;
    } catch (e) {
      print('❌ ProductService: ошибка - $e');
      rethrow;
    }
  }

  Future<Product?> getProductById(String id) async {
    return await _repository.getProductById(id);
  }

  Future<List<Product>> searchProducts(String query) async {
    if (query.isEmpty) {
      return await _repository.getAllProducts();
    }
    return await _repository.searchProducts(query);
  }

  Future<List<Product>> getProductsByCategory(String category) async {
    return await _repository.getProductsByCategory(category);
  }

  Future<void> addProduct(Product product) async {
    await _repository.addProduct(product);
  }

  Future<void> updateProduct(Product product) async {
    await _repository.updateProduct(product);
  }

  Future<void> deleteProduct(String id) async {
    await _repository.deleteProduct(id);
  }

  Future<void> takeProduct(String productId, String userId) async {
    await _repository.takeProduct(productId, userId);
  }

  Future<void> returnProduct(String productId) async {
    await _repository.returnProduct(productId);
  }

  Future<List<Product>> getAvailableProducts() async {
    return await _repository.getAvailableProducts();
  }

  Future<List<Product>> getTakenProducts() async {
    return await _repository.getTakenProducts();
  }
}