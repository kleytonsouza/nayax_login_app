import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/data/repositories/auth_repository.dart';
import 'package:nayax_login_app/data/services/auth_service.dart';
import 'package:nayax_login_app/data/services/auth_service_impl.dart';
import 'package:nayax_login_app/ui/home/home_view.dart';
import 'package:nayax_login_app/ui/login/login_view.dart';
import 'package:nayax_login_app/ui/login/login_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<http.Client>(create: (_) => http.Client()),

        Provider<AuthService>(
          create: (context) => AuthServiceImpl(
            client: context.read<http.Client>(),
            baseUrl: 'https://dummyjson.com',
          ),
        ),

        Provider<AuthRepository>(
          create: (context) => AuthRepositoryImpl(context.read<AuthService>()),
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
        '/login': (context) => Scaffold(body: LoginView()),
        '/home': (context) => Scaffold(body: HomeView()),
      },
    );
  }
}
