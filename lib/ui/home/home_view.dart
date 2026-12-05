import 'package:material_ui/material_ui.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF00FF00), Color(0xFF0000FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bem-vindo ao App de Login Nayax!', style: TextStyle(fontSize: 24, color: Colors.white)),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Sair', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      ),
    );
  }
}
