import '../../repositories/auth_repository.dart';
import '../../repositories/product_repository.dart';
import '../../repositories/interfaces/i_auth_repository.dart';
import '../../repositories/interfaces/i_product_repository.dart';
import '../../services/auth_service.dart';
import '../../services/product_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/product_provider.dart';

/// Service Locator для управления зависимостями
class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  // Репозитории
  late IAuthRepository _authRepository;
  late IProductRepository _productRepository;

  // Сервисы
  late AuthService _authService;
  late ProductService _productService;

  // Провайдеры
  late AuthProvider _authProvider;
  late ProductProvider _productProvider;

  void init() {
    // Инициализация репозиториев
    _authRepository = AuthRepository();
    _productRepository = ProductRepository();

    // Инициализация сервисов
    _authService = AuthService(repository: _authRepository);
    _productService = ProductService(repository: _productRepository);

    // Инициализация провайдеров
    _authProvider = AuthProvider(authService: _authService);
    _productProvider = ProductProvider(productService: _productService);
  }

  // Геттеры для доступа к зависимостям
  IAuthRepository get authRepository => _authRepository;
  IProductRepository get productRepository => _productRepository;
  AuthService get authService => _authService;
  ProductService get productService => _productService;
  AuthProvider get authProvider => _authProvider;
  ProductProvider get productProvider => _productProvider;

  // Метод для создания новых провайдеров (для тестов или пересоздания)
  AuthProvider createAuthProvider() {
    return AuthProvider(authService: _authService);
  }

  ProductProvider createProductProvider() {
    return ProductProvider(productService: _productService);
  }
}