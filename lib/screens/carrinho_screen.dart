import 'package:flutter/material.dart';
import 'package:meu_projeto_integrador/database/database_helper.dart';
import 'package:meu_projeto_integrador/models/cart_item_model.dart';
import 'package:meu_projeto_integrador/models/product_model.dart';

class CarrinhoScreen extends StatefulWidget {
  final int userId;

  const CarrinhoScreen({
    Key? key,
    required this.userId,
  }) : super(key: key);

  @override
  State<CarrinhoScreen> createState() => _CarrinhoScreenState();
}

class _CarrinhoScreenState extends State<CarrinhoScreen> {
  List<Map<String, dynamic>> _cartItems = [];
  double _total = 0.0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  Future<void> _loadCartItems() async {
    try {
      setState(() {
        _isLoading = true;
      });

      // Carrega os itens do carrinho do usuário
      final cartItemsData = await DatabaseHelper.instance.getCartItemsByUser(widget.userId);
      
      // Carrega informações completas dos produtos
      final allProductsData = await DatabaseHelper.instance.getAllProducts();
      final allProducts = allProductsData.map((e) => Product.fromMap(e)).toList();

      // Combina informações do carrinho com informações do produto
      List<Map<String, dynamic>> combinedCartItems = [];
      double total = 0.0;

      for (var cartItemData in cartItemsData) {
        final cartItem = CartItem.fromMap(cartItemData);
        final product = allProducts.firstWhere(
          (p) => p.id == cartItem.productId,
          orElse: () => Product(
            id: cartItem.productId,
            userId: 0,
            nome: 'Produto não encontrado',
            preco: 0.0,
            descricao: '',
            imageUrl: null,
            categoria: 'Outros',
          ),
        );

        final itemTotal = product.preco * cartItem.quantity;
        total += itemTotal;

        combinedCartItems.add({
          'id': cartItem.id,
          'productId': product.id,
          'nome': product.nome,
          'preco': product.preco,
          'quantidade': cartItem.quantity,
          'total': itemTotal,
        });
      }

      setState(() {
        _cartItems = combinedCartItems;
        _total = total;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao carregar carrinho: $e')),
      );
    }
  }

  Future<void> _updateItemQuantity(int cartItemId, int newQuantity) async {
    if (newQuantity <= 0) {
      await _removeItem(cartItemId);
      return;
    }

    try {
      await DatabaseHelper.instance.updateCartItemQuantity(cartItemId, newQuantity);
      await _loadCartItems(); // Recarrega os itens para atualizar o total
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao atualizar quantidade: $e')),
      );
    }
  }

  Future<void> _removeItem(int cartItemId) async {
    try {
      await DatabaseHelper.instance.deleteCartItem(cartItemId);
      await _loadCartItems(); // Recarrega os itens após remoção
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao remover item: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrinho'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _cartItems.isEmpty
              ? const Center(child: Text('Seu carrinho está vazio.'))
              : ListView.builder(
                  itemCount: _cartItems.length,
                  itemBuilder: (context, index) {
                    final item = _cartItems[index];
                    return Card(
                      margin: const EdgeInsets.all(8.0),
                      child: ListTile(
                        title: Text(item['nome']),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('R\$ ${item['preco'].toStringAsFixed(2)} cada'),
                            Text('Quantidade: ${item['quantidade']}'),
                            Text('Total: R\$ ${item['total'].toStringAsFixed(2)}'),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () => _updateItemQuantity(
                                item['id'],
                                item['quantidade'] - 1,
                              ),
                            ),
                            Text('${item['quantidade']}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () => _updateItemQuantity(
                                item['id'],
                                item['quantidade'] + 1,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _removeItem(item['id']),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: R\$ ${_total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(
              onPressed: _cartItems.isEmpty
                  ? null
                  : () {
                      // Navegar para a tela de checkout
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
              ),
              child: const Text('Finalizar Compra'),
            ),
          ],
        ),
      ),
    );
  }
}
