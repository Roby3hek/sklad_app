import '../models/user.dart';
import '../repositories/interfaces/i_auth_repository.dart';
import 'validation_service.dart';

class AuthService {
  final IAuthRepository _repository;
  final ValidationService _validator;

  AuthService({
    required IAuthRepository repository,
    ValidationService? validator,
  }) : _repository = repository,
       _validator = validator ?? ValidationService();

  Future<AuthResult> login(String email, String password) async {
    // Валидация
    final emailError = _validator.validateEmail(email);
    if (emailError != null) {
      return AuthResult.failure(emailError);
    }
    
    final passwordError = _validator.validatePassword(password);
    if (passwordError != null) {
      return AuthResult.failure(passwordError);
    }

    // Аутентификация
    final user = await _repository.login(email, password);
    if (user == null) {
      return AuthResult.failure('Неверный email или пароль');
    }

    return AuthResult.success(user);
  }

  Future<AuthResult> register(String name, String email, String password, String confirmPassword) async {
    // Валидация
    final nameError = _validator.validateName(name);
    if (nameError != null) {
      return AuthResult.failure(nameError);
    }

    final emailError = _validator.validateEmail(email);
    if (emailError != null) {
      return AuthResult.failure(emailError);
    }

    final passwordError = _validator.validatePassword(password);
    if (passwordError != null) {
      return AuthResult.failure(passwordError);
    }

    final confirmError = _validator.validatePasswordConfirmation(confirmPassword, password);
    if (confirmError != null) {
      return AuthResult.failure(confirmError);
    }

    // Проверка существования пользователя
    final exists = await _repository.userExists(email);
    if (exists) {
      return AuthResult.failure('Пользователь с таким email уже существует');
    }

    // Регистрация
    final user = await _repository.register(name, email, password);
    if (user == null) {
      return AuthResult.failure('Ошибка при регистрации');
    }

    return AuthResult.success(user);
  }

  Future<void> logout() async {
    await _repository.logout();
  }

  Future<User?> getCurrentUser() async {
    return await _repository.getCurrentUser();
  }

  Future<bool> isAuthenticated() async {
    return await _repository.getCurrentUser() != null;
  }
}

class AuthResult {
  final bool success;
  final User? user;
  final String? error;

  AuthResult._({required this.success, this.user, this.error});

  factory AuthResult.success(User user) {
    return AuthResult._(success: true, user: user);
  }

  factory AuthResult.failure(String error) {
    return AuthResult._(success: false, error: error);
  }
}