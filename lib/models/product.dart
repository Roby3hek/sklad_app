class Product {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String status; // 'free' или 'occupied'
  final String category; // 'pipelines', 'fittings', 'measuring', 'fasteners', 'control', 'other'
  final String article;
  final String unit;
  final int quantity;
  final String storageLocation;
  final String createdAt;
  String? lastUpdated;
  String? takenBy;
  String? qrData;

  Product({
    required this.id,
    required this.name,
    required this.description,
    this.imageUrl = 'https://via.placeholder.com/300x200/cccccc/000000?text=Нет+изображения',
    this.status = 'free',
    this.category = 'other',
    required this.article,
    required this.unit,
    required this.quantity,
    required this.storageLocation,
    String? createdAt,
    this.lastUpdated,
    this.takenBy,
    this.qrData,
  }) : createdAt = createdAt ?? DateTime.now().toIso8601String();

  // Фабричный метод для создания товара
  factory Product.gazprommash({
    required String id,
    required String name,
    required String description,
    required String article,
    required String unit,
    required int quantity,
    required String storageCode,
    String category = 'other',
    String imageUrl = 'https://via.placeholder.com/300x200/cccccc/000000?text=Нет+изображения',
    String? qrData,
  }) {
    return Product(
      id: id,
      name: name,
      description: description,
      article: article,
      unit: unit,
      quantity: quantity,
      storageLocation: storageCode,
      category: category,
      imageUrl: imageUrl,
      qrData: qrData,
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? status,
    String? category,
    String? article,
    String? unit,
    int? quantity,
    String? storageLocation,
    String? lastUpdated,
    String? takenBy,
    String? qrData,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      status: status ?? this.status,
      category: category ?? this.category,
      article: article ?? this.article,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
      storageLocation: storageLocation ?? this.storageLocation,
      createdAt: createdAt,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      takenBy: takenBy ?? this.takenBy,
      qrData: qrData ?? this.qrData,
    );
  }

  bool get isFree => status == 'free';
  bool get isTaken => status == 'occupied';

  Product take(String userId) {
    return copyWith(
      status: 'occupied',
      takenBy: userId,
      lastUpdated: DateTime.now().toIso8601String(),
    );
  }

  Product returnProduct() {
    return copyWith(
      status: 'free',
      takenBy: null,
      lastUpdated: DateTime.now().toIso8601String(),
    );
  }

  // Вспомогательные методы для отображения
  String get statusDisplayName {
    return status == 'free' ? 'Свободен' : 'Занят';
  }

  String get categoryDisplayName {
    switch (category) {
      case 'pipelines':
        return 'Трубопроводы';
      case 'fittings':
        return 'Арматура';
      case 'measuring':
        return 'Измерения';
      case 'fasteners':
        return 'Крепёж';
      case 'control':
        return 'КИПиА';
      default:
        return 'Прочее';
    }
  }

  String get categoryIcon {
    switch (category) {
      case 'pipelines':
        return '🔧';
      case 'fittings':
        return '⚙️';
      case 'measuring':
        return '📊';
      case 'fasteners':
        return '🔩';
      case 'control':
        return '💻';
      default:
        return '📦';
    }
  }
}