import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/config/api_config.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';
import 'package:nayax_login_app/data/repositories/product_repository.dart';
import 'package:nayax_login_app/data/services/auth_service.dart';
import 'package:nayax_login_app/data/services/auth_service_impl.dart';
import 'package:nayax_login_app/data/services/product_service.dart';
import 'package:nayax_login_app/data/services/product_service_impl.dart';
import 'package:nayax_login_app/ui/home/home_view.dart';
import 'package:nayax_login_app/ui/login/login_view.dart';
import 'package:nayax_login_app/ui/login/login_view_model.dart';
import 'package:nayax_login_app/ui/products/products_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<http.Client>(create: (_) => http.Client()),

        Provider<AuthService>(
          create: (context) => AuthServiceImpl(
            client: context.read<http.Client>(),
            baseUrl: ApiConfig.baseUrl,
          ),
        ),

        Provider<ProductService>(
          create: (context) => ProductServiceImpl(
            client: context.read<http.Client>(),
            baseUrl: ApiConfig.baseUrl,
          ),
        ),

        Provider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(context.read<AuthService>()),
        ),
        
        Provider<ProductRepository>(
          create: (context) =>
              ProductRepositoryImpl(context.read<ProductService>()),
        ),

        ChangeNotifierProvider<ProductsViewModel>(
          create: (context) =>
              ProductsViewModel(context.read<ProductRepository>())
                ..loadProducts(),
        ),

        ChangeNotifierProvider<LoginViewModel>(
          create: (context) => LoginViewModel(context.read<AuthRepository>()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App Nayax',
      initialRoute: '/login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/login': (context) => const LoginView(),
        '/home': (context) => const HomeView(),
      },
    );
  }
}
