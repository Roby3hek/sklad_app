class StorageLocation {
  final String id;
  final String section;
  final String rack;
  final String shelf;
  final String description;

  StorageLocation({
    required this.id,
    required this.section,
    required this.rack,
    required this.shelf,
    this.description = '',
  });

  String get fullCode => '$section-$rack-$shelf';
  
  @override
  String toString() => fullCode;

  factory StorageLocation.fromString(String code) {
    final parts = code.split('-');
    return StorageLocation(
      id: code,
      section: parts.isNotEmpty ? parts[0] : 'A',
      rack: parts.length > 1 ? parts[1] : '1',
      shelf: parts.length > 2 ? parts[2] : '1',
    );
  }
}