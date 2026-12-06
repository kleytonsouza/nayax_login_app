import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/ui/home/home_view_model.dart';
import 'package:provider/provider.dart';
import 'package:nayax_login_app/ui/products/products_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();
    final user = viewModel.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ), // Mostra o ícone de menu automaticamente
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info),
                      SizedBox(width: 8),
                      const Flexible(
                        child: Text(
                          'Informações:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Detalhes do usuário...'),
                      const SizedBox(height: 8),
                      Text('Nome de Usuário: ${user.username}'),
                      Text('Primeiro nome: ${user.firstName}'),
                      Text('Sobrenome: ${user.lastName}'),
                      Text('Email: ${user.email}'),
                      Text(
                        'Gênero: ${user.gender?.name ?? 'Gênero não especificado'}',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Olá, ${viewModel.displayName}, bem-vindo(a)!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const Expanded(child: ProductsView()),
          Container(
            color: const Color.fromARGB(255, 52, 59, 65),
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: 24, top: 8, left: 64, right: 64),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                  horizontal: 48,
                  vertical: 8,
                ),
              ),
              onPressed: viewModel.isLoggingOut
                  ? null
                  : () async {
                      final success = await viewModel.logout();
                      if (!context.mounted) return;
                      if (success) {
                        Navigator.of(
                          context,
                        ).pushNamedAndRemoveUntil('/login', (route) => false);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              viewModel.errorMessage ??
                                  'Não foi possível sair.',
                            ),
                          ),
                        );
                      }
                    },
              child: const Text(
                'Sair',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
