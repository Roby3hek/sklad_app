import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final MobileScannerController _controller = MobileScannerController();
  bool _isProcessing = false;
  String? _scannedData;
  bool _hasPermission = false;
  bool _isStarted = false;

  @override
  void initState() {
    super.initState();
    _checkCameraPermission();
  }

  Future<void> _checkCameraPermission() async {
    final status = await Permission.camera.request();
    setState(() {
      _hasPermission = status == PermissionStatus.granted;
      if (_hasPermission) {
        _isStarted = true;
      }
    });
    
    if (!_hasPermission && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Нет доступа к камере. Разрешите доступ в настройках.'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Сканирование QR-кода'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.flip_camera_android),
            onPressed: () {
              try {
                _controller.switchCamera();
              } catch (e) {
                // Игнорируем ошибку
              }
            },
            tooltip: 'Переключить камеру',
          ),
        ],
      ),
      body: Column(
        children: [
          // Камера
          Expanded(
            flex: 2,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_hasPermission)
                  MobileScanner(
                    controller: _controller,
                    onDetect: (capture) {
                      if (_isProcessing) return;
                      
                      final List<Barcode> barcodes = capture.barcodes;
                      if (barcodes.isNotEmpty) {
                        final String? data = barcodes.first.rawValue;
                        if (data != null && data.isNotEmpty) {
                          _handleScannedData(data);
                        }
                      }
                    },
                  )
                else
                  const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Нет доступа к камере',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                
                // Рамка сканирования
                if (_hasPermission)
                  Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner,
                      color: Colors.white54,
                      size: 80,
                    ),
                  ),
                
                // Уголки рамки
                if (_hasPermission)
                  const Positioned.fill(
                    child: CustomPaint(
                      painter: _CornerPainter(),
                    ),
                  ),
              ],
            ),
          ),
          
          // Информационная панель
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'Наведите камеру на QR-код',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                if (_isProcessing)
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      ),
                      SizedBox(width: 8),
                      Text('Обработка...'),
                    ],
                  ),
                if (_scannedData != null && !_isProcessing) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '✅ Данные из QR-кода:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _scannedData!,
                          style: const TextStyle(fontSize: 14),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  'Статус: ${_isStarted ? "Сканирование" : "Остановлено"}',
                  style: TextStyle(
                    color: _isStarted ? Colors.green : Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                // Кнопка запроса доступа
                if (!_hasPermission)
                  ElevatedButton.icon(
                    onPressed: () => _checkCameraPermission(),
                    icon: const Icon(Icons.camera),
                    label: const Text('Запросить доступ к камере'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleScannedData(String data) async {
    if (_isProcessing) return;
    
    setState(() {
      _isProcessing = true;
      _scannedData = data;
    });

    // Обработка данных
    try {
      // Парсим данные QR-кода
      final Map<String, String> parsedData = _parseQrData(data);
      
      if (parsedData.isEmpty) {
        throw Exception('Некорректный QR-код');
      }

      // Ищем товар по артикулу
      // TODO: Реализовать поиск товара и взятие/возврат
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Найден товар: ${parsedData['name'] ?? 'Неизвестно'}'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      }
      
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        // Возвращаем результат
        Navigator.pop(context, parsedData);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ошибка: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
      // Сбрасываем состояние, чтобы можно было сканировать снова
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  Map<String, String> _parseQrData(String data) {
    try {
      // Ожидаем формат: {article: xxx, name: xxx, ...}
      final clean = data.replaceAll('{', '').replaceAll('}', '');
      final pairs = clean.split(', ');
      final map = <String, String>{};
      
      for (final pair in pairs) {
        final parts = pair.split(': ');
        if (parts.length == 2) {
          map[parts[0]] = parts[1].replaceAll("'", '');
        }
      }
      return map;
    } catch (_) {
      return {};
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

// Рисование углов рамки
class _CornerPainter extends CustomPainter {
  const _CornerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    const cornerSize = 30.0;
    const boxSize = 125.0;

    // Верхний левый угол
    canvas.drawLine(
      Offset(center.dx - boxSize, center.dy - boxSize),
      Offset(center.dx - boxSize + cornerSize, center.dy - boxSize),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - boxSize, center.dy - boxSize),
      Offset(center.dx - boxSize, center.dy - boxSize + cornerSize),
      paint,
    );

    // Верхний правый угол
    canvas.drawLine(
      Offset(center.dx + boxSize, center.dy - boxSize),
      Offset(center.dx + boxSize - cornerSize, center.dy - boxSize),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + boxSize, center.dy - boxSize),
      Offset(center.dx + boxSize, center.dy - boxSize + cornerSize),
      paint,
    );

    // Нижний левый угол
    canvas.drawLine(
      Offset(center.dx - boxSize, center.dy + boxSize),
      Offset(center.dx - boxSize + cornerSize, center.dy + boxSize),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - boxSize, center.dy + boxSize),
      Offset(center.dx - boxSize, center.dy + boxSize - cornerSize),
      paint,
    );

    // Нижний правый угол
    canvas.drawLine(
      Offset(center.dx + boxSize, center.dy + boxSize),
      Offset(center.dx + boxSize - cornerSize, center.dy + boxSize),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx + boxSize, center.dy + boxSize),
      Offset(center.dx + boxSize, center.dy + boxSize - cornerSize),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}