import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../models/product.dart';
import '../models/product_category.dart';
import '../providers/product_provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _articleController = TextEditingController();
  final _unitController = TextEditingController();
  final _quantityController = TextEditingController();
  final _storageController = TextEditingController();
  
  ProductCategory _selectedCategory = ProductCategory.other;
  String? _generatedQrData;
  bool _isLoading = false;
  bool _qrGenerated = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Добавление товара'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Название
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Название товара *',
                  prefixIcon: Icon(Icons.inventory),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите название';
                  }
                  if (value.length < 3) {
                    return 'Минимум 3 символа';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Описание
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Описание',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Артикул
              TextFormField(
                controller: _articleController,
                decoration: const InputDecoration(
                  labelText: 'Артикул *',
                  prefixIcon: Icon(Icons.code),
                  border: OutlineInputBorder(),
                  helperText: 'Уникальный код товара',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите артикул';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Категория
              DropdownButtonFormField<ProductCategory>(
                value: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Категория *',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                items: ProductCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Row(
                      children: [
                        Icon(category.icon, size: 20, color: category.color),
                        const SizedBox(width: 8),
                        Text(category.displayName),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  }
                },
                validator: (value) {
                  if (value == null) return 'Выберите категорию';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Единица измерения
              TextFormField(
                controller: _unitController,
                decoration: const InputDecoration(
                  labelText: 'Единица измерения *',
                  prefixIcon: Icon(Icons.scale),
                  border: OutlineInputBorder(),
                  helperText: 'шт, м, кг и т.д.',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите единицу измерения';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Количество
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Количество *',
                  prefixIcon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите количество';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Введите число';
                  }
                  if (int.parse(value) < 0) {
                    return 'Количество не может быть отрицательным';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Место хранения
              TextFormField(
                controller: _storageController,
                decoration: const InputDecoration(
                  labelText: 'Место хранения *',
                  prefixIcon: Icon(Icons.location_on),
                  border: OutlineInputBorder(),
                  helperText: 'Формат: Секция-Ряд-Полка (A-3-1)',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите место хранения';
                  }
                  if (!RegExp(r'^[A-Za-z]-\d+-\d+$').hasMatch(value)) {
                    return 'Формат: Секция-Ряд-Полка (A-3-1)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Кнопка генерации QR
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _generateQR,
                icon: const Icon(Icons.qr_code),
                label: Text(_qrGenerated ? 'Обновить QR-код' : 'Сгенерировать QR-код'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 16),

              // Отображение QR-кода
              if (_qrGenerated && _generatedQrData != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Column(
                    children: [
                      QrImageView(
                        data: _generatedQrData!,
                        version: QrVersions.auto,
                        size: 200,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Артикул: ${_articleController.text}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Название: ${_nameController.text}',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 16),

              // Кнопка сохранения
              ElevatedButton(
                onPressed: _isLoading ? null : _saveProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Сохранить товар'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _generateQR() {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Заполните все обязательные поля'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final qrData = 'Артикул: ${_articleController.text}\n'
                    'Название: ${_nameController.text}\n'
                    'Категория: ${_selectedCategory.displayName}\n'
                    'Место: ${_storageController.text}';

    setState(() {
      _generatedQrData = qrData;
      _qrGenerated = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ QR-код сгенерирован!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 1),
      ),
    );
  }

    Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Заполните все обязательные поля'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Формируем QR-данные
    String qrData = _generatedQrData ?? 
                    'Артикул: ${_articleController.text}\n'
                    'Название: ${_nameController.text}\n'
                    'Категория: ${_selectedCategory.displayName}\n'
                    'Место: ${_storageController.text}';

    setState(() => _isLoading = true);

    try {
      final product = Product.gazprommash(
        id: 'P${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text,
        description: _descriptionController.text,
        article: _articleController.text,
        unit: _unitController.text,
        quantity: int.parse(_quantityController.text),
        storageCode: _storageController.text,
        category: _selectedCategory.name, // <-- ИСПРАВЛЕНО: передаем строку
        qrData: qrData,
      );

      final productProvider = Provider.of<ProductProvider>(context, listen: false);
      await productProvider.addProduct(product);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Товар успешно добавлен!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ошибка: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _articleController.dispose();
    _unitController.dispose();
    _quantityController.dispose();
    _storageController.dispose();
    super.dispose();
  }
}