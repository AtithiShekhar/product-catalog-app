import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:product_catalog_app/core/network/dio_client.dart';
import 'package:product_catalog_app/core/theme/app_theme.dart';
import 'package:product_catalog_app/data/repositories/auth_repository.dart';
import 'package:product_catalog_app/data/repositories/product_repository.dart';
import 'package:product_catalog_app/presentation/screens/auth/login_screen.dart';
import 'package:product_catalog_app/presentation/screens/home/home_screen.dart';
import 'package:product_catalog_app/presentation/viewmodels/auth_viewmodel.dart';
import 'package:product_catalog_app/presentation/viewmodels/product_viewmodel.dart';
import 'package:product_catalog_app/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  final storageService = StorageService();
  await storageService.init();

  // Initialize repositories
  final dioClient = DioClient();
  final authRepository = AuthRepository(storageService);
  final productRepository = ProductRepository(dioClient);

  runApp(
    MyApp(
      authRepository: authRepository,
      productRepository: productRepository,
    ),
  );
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;
  final ProductRepository productRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.productRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(authRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductViewModel(productRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Product Catalog',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AppInitializer(),
      ),
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    final authViewModel = context.read<AuthViewModel>();
    await authViewModel.checkAuthStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewModel>(
      builder: (context, authViewModel, _) {
        if (authViewModel.state == AuthState.initial) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (authViewModel.isAuthenticated) {
          return const HomeScreen();
        }

        return const LoginScreen();
      },
    );
  }
}
