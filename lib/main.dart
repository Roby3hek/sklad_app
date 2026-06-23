import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'database/database_helper.dart';
import 'repositories/auth_repository.dart';
import 'repositories/product_repository.dart';
import 'repositories/interfaces/i_auth_repository.dart';
import 'repositories/interfaces/i_product_repository.dart';
import 'services/auth_service.dart';
import 'services/product_service.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await DatabaseHelper().init();
  print('✅ База данных инициализирована');
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final IAuthRepository authRepository = AuthRepository();
    final IProductRepository productRepository = ProductRepository();
    
    final AuthService authService = AuthService(repository: authRepository);
    final ProductService productService = ProductService(repository: productRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(authService: authService),
        ),
        ChangeNotifierProvider<ProductProvider>(
          create: (_) => ProductProvider(productService: productService),
        ),
      ],
      child: MaterialApp(
        title: 'Складской учёт Газпроммаш',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          useMaterial3: true,
        ),
        home: const LoginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}