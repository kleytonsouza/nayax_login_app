import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/ui/home/home_view.dart';
import 'package:nayax_login_app/ui/login/login_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App Nayax',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Scaffold(body: LoginPage()),
    );
  }
}
