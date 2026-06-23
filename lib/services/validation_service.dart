class ValidationService {
  static final ValidationService _instance = ValidationService._internal();
  factory ValidationService() => _instance;
  ValidationService._internal();

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите email';
    }
    final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Введите корректный email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите пароль';
    }
    if (value.length < 6) {
      return 'Пароль должен быть не менее 6 символов';
    }
    return null;
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите имя';
    }
    if (value.length < 2) {
      return 'Имя должно быть не менее 2 символов';
    }
    return null;
  }

  String? validatePasswordConfirmation(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Подтвердите пароль';
    }
    if (value != password) {
      return 'Пароли не совпадают';
    }
    return null;
  }

  String? validateProductName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите название товара';
    }
    if (value.length < 3) {
      return 'Название должно быть не менее 3 символов';
    }
    return null;
  }

  String? validateArticle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите артикул';
    }
    if (value.length < 2) {
      return 'Артикул должен быть не менее 2 символов';
    }
    return null;
  }

  String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите количество';
    }
    final intValue = int.tryParse(value);
    if (intValue == null || intValue < 0) {
      return 'Введите корректное количество';
    }
    return null;
  }
}