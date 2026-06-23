class Operation {
  final String id;
  final String productId;
  final String userId;
  final String userName;
  final String productName;
  final String type; // 'take' или 'return'
  final String timestamp;

  Operation({
    required this.id,
    required this.productId,
    required this.userId,
    required this.userName,
    required this.productName,
    required this.type,
    String? timestamp,
  }) : timestamp = timestamp ?? DateTime.now().toIso8601String();

  String get typeDisplayName {
    return type == 'take' ? 'Взял' : 'Вернул';
  }
}