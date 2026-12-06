import 'package:material_ui/material_ui.dart';
import 'package:nayax_login_app/ui/products/product_details_view.dart';
import 'package:nayax_login_app/ui/products/products_view_model.dart';
import 'package:provider/provider.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductsViewModel>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: DropdownButtonFormField<String>(
            initialValue: viewModel.selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Categoria',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem<String>(
                value: null,
                child: Text('Todas as categorias'),
              ),
              ...viewModel.categories.map(
                (category) => DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                ),
              ),
            ],
            onChanged: viewModel.selectCategory,
          ),
        ),
        if (viewModel.categoriesError != null)
          TextButton(
            onPressed: viewModel.loadCategories,
            child: Text(
              '${viewModel.categoriesError} Tentar novamente',
            ),
          ),
        Expanded(
          child: _buildProducts(context, viewModel),
        ),
      ],
    );
  }

  Widget _buildProducts(
    BuildContext context,
    ProductsViewModel viewModel,
  ) {
    if (viewModel.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (viewModel.products.isEmpty && viewModel.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(viewModel.errorMessage!),
            TextButton(
              onPressed: viewModel.loadProducts,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }

    if (viewModel.products.isEmpty) {
      return const Center(
        child: Text('Nenhum produto encontrado.'),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter < 300 &&
            viewModel.errorMessage == null) {
          viewModel.loadMore();
        }

        return false;
      },
      child: ListView.builder(
        itemCount: viewModel.products.length +
            (viewModel.isLoadingMore || viewModel.errorMessage != null ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == viewModel.products.length) {
            if (viewModel.isLoadingMore) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            return TextButton(
              onPressed: viewModel.loadMore,
              child: Text(
                '${viewModel.errorMessage} Tentar novamente',
              ),
            );
          }

          final product = viewModel.products[index];

          return ListTile(
            leading: Image.network(
              product.thumbnail,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.image_not_supported);
              },
            ),
            title: Text(product.title),
            subtitle: Text('\$ ${product.price.toStringAsFixed(2)}'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ProductDetailsView(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}