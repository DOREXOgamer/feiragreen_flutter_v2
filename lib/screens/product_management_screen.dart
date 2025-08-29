import 'package:flutter/material.dart';
import 'package:meu_projeto_integrador/database/database_helper.dart';
import 'package:meu_projeto_integrador/models/product_model.dart';

class ProductManagementScreen extends StatefulWidget {
  final int userId;

  const ProductManagementScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<ProductManagementScreen> createState() => _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final productsData = await DatabaseHelper.instance.getProductsByUser(widget.userId);
    setState(() {
      _products = productsData.map((e) => Product.fromMap(e)).toList();
    });
  }

  Future<void> _showProductDialog({Product? product}) async {
    final nomeController = TextEditingController(text: product?.nome ?? '');
    final precoController = TextEditingController(text: product?.preco.toString() ?? '');
    final descricaoController = TextEditingController(text: product?.descricao ?? '');
    final imageUrlController = TextEditingController(text: product?.imageUrl ?? '');
    String selectedCategoria = product?.categoria ?? 'Outros';

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(product == null ? 'Adicionar Produto' : 'Editar Produto'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nomeController,
                  decoration: const InputDecoration(labelText: 'Nome'),
                ),
                TextField(
                  controller: precoController,
                  decoration: const InputDecoration(labelText: 'Preço'),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
                TextField(
                  controller: descricaoController,
                  decoration: const InputDecoration(labelText: 'Descrição'),
                ),
                TextField(
                  controller: imageUrlController,
                  decoration: const InputDecoration(labelText: 'URL da Imagem'),
                ),
                DropdownButtonFormField<String>(
                  value: selectedCategoria,
                  decoration: const InputDecoration(labelText: 'Categoria'),
                  items: const [
                    DropdownMenuItem(value: 'Fruta', child: Text('Frutas')),
                    DropdownMenuItem(value: 'Verdura', child: Text('Verduras')),
                    DropdownMenuItem(value: 'Hortaliça', child: Text('Hortaliças')),
                    DropdownMenuItem(value: 'Legume', child: Text('Legumes')),
                    DropdownMenuItem(value: 'Outros', child: Text('Outros')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedCategoria = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                final nome = nomeController.text.trim();
                final preco = double.tryParse(precoController.text.trim()) ?? 0.0;
                final descricao = descricaoController.text.trim();
                final imageUrl = imageUrlController.text.trim();

                if (nome.isEmpty || preco <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nome e preço são obrigatórios e preço deve ser maior que zero')),
                  );
                  return;
                }

                final newProduct = Product(
                  id: product?.id,
                  userId: widget.userId,
                  nome: nome,
                  preco: preco,
                  descricao: descricao,
                  imageUrl: imageUrl,
                  categoria: selectedCategoria,
                );

                if (product == null) {
                  await DatabaseHelper.instance.insertProduct(newProduct.toMap());
                } else {
                  await DatabaseHelper.instance.updateProduct(newProduct.toMap());
                }

                await _loadProducts();
                Navigator.pop(context);
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _deleteProduct(int id) async {
    await DatabaseHelper.instance.deleteProduct(id);
    await _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Produtos'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          final product = _products[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: product.imageUrl != null && product.imageUrl!.isNotEmpty
                  ? Image.network(product.imageUrl!, width: 50, height: 50, fit: BoxFit.cover)
                  : const Icon(Icons.image_not_supported),
              title: Text(product.nome),
              subtitle: Text('R\$ ${product.preco.toStringAsFixed(2)}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _showProductDialog(product: product),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteProduct(product.id!),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2E7D32),
        onPressed: () => _showProductDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
