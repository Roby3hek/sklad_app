import 'package:flutter/material.dart';

enum ProductStatus {
  free,
  occupied;

  String get displayName {
    switch (this) {
      case ProductStatus.free:
        return 'Свободен';
      case ProductStatus.occupied:
        return 'Занят';
    }
  }

  Color get color {
    switch (this) {
      case ProductStatus.free:
        return Colors.green;
      case ProductStatus.occupied:
        return Colors.red;
    }
  }

  IconData get icon {
    switch (this) {
      case ProductStatus.free:
        return Icons.check_circle;
      case ProductStatus.occupied:
        return Icons.block;
    }
  }
}