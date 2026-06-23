import 'package:flutter/material.dart';

enum ProductCategory {
  pipelines,
  fittings,
  measuring,
  fasteners,
  control,
  other;

  String get displayName {
    switch (this) {
      case ProductCategory.pipelines:
        return 'Трубопроводы';
      case ProductCategory.fittings:
        return 'Арматура';
      case ProductCategory.measuring:
        return 'Измерения';
      case ProductCategory.fasteners:
        return 'Крепёж';
      case ProductCategory.control:
        return 'КИПиА';
      case ProductCategory.other:
        return 'Прочее';
    }
  }

  IconData get icon {
    switch (this) {
      case ProductCategory.pipelines:
        return Icons.settings_ethernet;
      case ProductCategory.fittings:
        return Icons.rotate_right;
      case ProductCategory.measuring:
        return Icons.speed;
      case ProductCategory.fasteners:
        return Icons.build;
      case ProductCategory.control:
        return Icons.memory;
      case ProductCategory.other:
        return Icons.inventory;
    }
  }

  Color get color {
    switch (this) {
      case ProductCategory.pipelines:
        return Colors.orange;
      case ProductCategory.fittings:
        return Colors.orange;
      case ProductCategory.measuring:
        return Colors.orange;
      case ProductCategory.fasteners:
        return Colors.orange;
      case ProductCategory.control:
        return Colors.orange;
      case ProductCategory.other:
        return Colors.orange;
    }
  }
}