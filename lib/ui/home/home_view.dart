import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/ui/login/login_view_model.dart';
import 'package:provider/provider.dart';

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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Olá, ${context.read<LoginViewModel>().user?.username[0].toUpperCase()}${context.read<LoginViewModel>().user?.username?.substring(1).toLowerCase() ?? 'Usuário'},',
                    style: const TextStyle(fontSize: 24, color: Colors.white),
                  ),
                  Text(
                    ' bem-vindo(a)!',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<LoginViewModel>().logout();

                // 2. Volta para o login e apaga todo o histórico de navegação anterior
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: const Text('Sair', style: TextStyle(color: Colors.red, fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
