import 'package:flutter/material.dart';
import 'package:meu_projeto_integrador/database/database_helper.dart';
import 'package:meu_projeto_integrador/models/product_model.dart';
import 'package:meu_projeto_integrador/screens/profile_screen.dart';
import 'package:meu_projeto_integrador/screens/carrinho_screen.dart';
import 'package:meu_projeto_integrador/screens/busca_screen.dart';


class HomeScreen extends StatefulWidget {
  final Map<String, dynamic> user;

  const HomeScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _products = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      setState(() {
        _isLoading = true;
        _errorMessage = '';
      });
      
      // Carrega todos os produtos, não apenas os do usuário atual
      final productsData = await DatabaseHelper.instance.getAllProducts();
      
      setState(() {
        _products = productsData.map((e) => Product.fromMap(e)).toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Erro ao carregar produtos: $e';
      });
    }
  }
  void _goToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen(user: widget.user)),
    );
  }
  void _goToCar() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CarrinhoScreen(
        userId: widget.user['id'], // Passa o ID do usuário atual
      )),
    );
  }
  void _goToBusca() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BuscaScreen()),
    );
  }

  Future<void> _addToCart(Product product) async {
    try {
      // Verifica se o produto já está no carrinho do usuário
      final cartItems = await DatabaseHelper.instance.getCartItemsByUser(widget.user['id']);
      final existingItem = cartItems.firstWhere(
        (item) => item['productId'] == product.id,
        orElse: () => {},
      );

      if (existingItem.isNotEmpty) {
        // Se já existe, aumenta a quantidade
        await DatabaseHelper.instance.updateCartItemQuantity(
          existingItem['id'],
          existingItem['quantity'] + 1,
        );
      } else {
        // Se não existe, adiciona novo item
        final cartItem = {
          'userId': widget.user['id'],
          'productId': product.id,
          'quantity': 1,
          'createdAt': DateTime.now().toIso8601String(),
        };
        await DatabaseHelper.instance.insertCartItem(cartItem);
      }

      // Atualiza o estado para refletir a mudança no badge
      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${product.nome} adicionado ao carrinho!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro ao adicionar ao carrinho: $e')),
      );
    }
  }

  Future<int> _getCartItemCount() async {
    try {
      final cartItems = await DatabaseHelper.instance.getCartItemsByUser(widget.user['id']);
      int total = 0;
      for (var item in cartItems) {
        total += item['quantity'] as int;
      }
      return total;
    } catch (e) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Define cor verde FeiraGreen.
    const Color primaryGreen = Color(0xFF2E7D32);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Image.asset(
              'assets/imagens/LogoFeiraGreen.png', // coloque seu logo aqui
              height: 35,
            ),
            const SizedBox(width: 8),          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: primaryGreen),
            onPressed: _goToBusca,
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart, color: primaryGreen),
                onPressed: _goToCar,
              ),
              FutureBuilder<int>(
                future: _getCartItemCount(),
                builder: (context, snapshot) {
                  final count = snapshot.data ?? 0;
                  if (count > 0) {
                    return Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 12,
                          minHeight: 12,
                        ),
                        child: Text(
                          count.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          IconButton(
            icon: Icon(Icons.person, color: primaryGreen),
            onPressed: _goToProfile,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Banner destaque
            Container(
              margin: const EdgeInsets.all(16),
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: const DecorationImage(
                  image: AssetImage('assets/imagens/baners/imagem1.png'), // banner local
                  fit: BoxFit.cover,
                ),
              ),
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'FINAL DE SEMANA FRUTAS E VERDURAS\nOFERTAS COM 50% OFF',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    shadows: [Shadow(blurRadius: 3, color: Colors.black)],
                  ),
                ),
              ),
            ),

            // Título e descrição produtos em destaque
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: const [
                  Text(
                    'Produtos em Destaque',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Conheça alguns dos nossos produtos mais populares, cultivados com carinho por famílias agricultoras.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Lista de produtos em grid limpa e clara
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _products.isEmpty
                  ? const Center(child: Text('Nenhum produto encontrado.'))
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.7,
                      ),
                      itemCount: _products.length,
                      itemBuilder: (context, index) {
                        final product = _products[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: product.imageUrl != null &&
                                        product.imageUrl!.isNotEmpty
                                    ? ClipRRect(
                                        borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(12),
                                            topRight: Radius.circular(12)),
                                        child: Image.network(
                                          product.imageUrl!,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        ),
                                      )
                                    : Container(
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                              topRight: Radius.circular(12)),
                                        ),
                                        child: const Icon(Icons.image_not_supported,
                                            size: 40, color: Colors.grey),
                                      ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                child: Text(
                                  product.nome,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Text(
                                  'R\$ ${product.preco.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                      color: Color(0xFF2E7D32), fontSize: 13),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 8),
                                child: OutlinedButton(
                                  onPressed: () {
                                    _addToCart(product);
                                  },
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Color(0xFF2E7D32)),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16)),
                                    minimumSize: const Size(double.infinity, 32),
                                  ),
                                  child: const Text(
                                    'Adicionar',
                                    style: TextStyle(color: Color(0xFF2E7D32)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 24),

            // Footer simples
            Container(
              width: double.infinity,
              color: Colors.grey[100],
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
              child: Column(
                children: [
                  Image.asset(
                    'assets/imagens/LogoFeiraGreen.png',
                    height: 40,
                    color: primaryGreen,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '© 2025 FeiraGreen. Todos os direitos reservados.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.facebook, color: Colors.grey, size: 20),
                      SizedBox(width: 12),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[50],
    );
  }
}