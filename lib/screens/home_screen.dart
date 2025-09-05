import 'package:flutter/material.dart';
import 'package:meu_projeto_integrador/database/database_helper.dart';
import 'package:meu_projeto_integrador/models/product_model.dart';
import 'package:meu_projeto_integrador/screens/profile_screen.dart';
import 'package:meu_projeto_integrador/screens/carrinho_screen.dart';
import 'package:meu_projeto_integrador/screens/busca_screen.dart';
import 'package:meu_projeto_integrador/components/components.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic> user;

  const HomeScreen({super.key, required this.user});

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

  Future<void> _goToProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen(user: widget.user)),
    );
    // Atualiza os produtos e o estado ao voltar
    await _loadProducts();
    setState(() {});
  }

  Future<void> _refreshProducts() async {
    await _loadProducts();
    setState(() {});
  }

  Future<void> _goToCar() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => CarrinhoScreen(
                userId: widget.user['id'], // Passa o ID do usuário atual
              )),
    );
    // Atualiza os produtos e o estado ao voltar
    await _loadProducts();
    setState(() {});
  }

  Future<void> _goToBusca() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BuscaScreen()),
    );
    // Atualiza os produtos e o estado ao voltar
    await _loadProducts();
    setState(() {});
  }

  Future<void> _addToCart(Product product) async {
    try {
      // Verifica se o produto já está no carrinho do usuário
      final cartItems =
          await DatabaseHelper.instance.getCartItemsByUser(widget.user['id']);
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
      final cartItems =
          await DatabaseHelper.instance.getCartItemsByUser(widget.user['id']);
      int total = 0;
      for (var item in cartItems) {
        total += item['quantity'] as int;
      }
      return total;
    } catch (e) {
      return 0;
    }
  }

  Widget _buildProductImage(String imageUrl, {double? height}) {
    // Check if it's a local asset (starts with 'assets/')
    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height ?? 150,
            color: Colors.grey[200],
            child: const Icon(Icons.image_not_supported,
                size: 40, color: Colors.grey),
          );
        },
      );
    } else {
      // Assume it's a network URL
      return Image.network(
        imageUrl,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height ?? 150,
            color: Colors.grey[200],
            child: const Icon(Icons.image_not_supported,
                size: 40, color: Colors.grey),
          );
        },
      );
    }
  }

  void _showProductDetails(Product product) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(product.nome),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (product.imageUrl != null && product.imageUrl!.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _buildProductImage(product.imageUrl!, height: 150),
                  ),
                const SizedBox(height: 16),
                Text(
                  'Preço: R\$ ${product.preco.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(height: 8),
                if (product.descricao != null && product.descricao!.isNotEmpty)
                  Text(
                    'Descrição: ${product.descricao}',
                    style: const TextStyle(fontSize: 14),
                  ),
                const SizedBox(height: 8),
                Text(
                  'ID do Produto: ${product.id}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Fechar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _addToCart(product);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
              ),
              child: const Text(
                'Adicionar ao Carrinho',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Home',
        onSearchPressed: _goToBusca,
        onCartPressed: _goToCar,
        onProfilePressed: _goToProfile,
        cartItemCount: 0, // This will be updated with actual count
      ),
      body: RefreshIndicator(
        onRefresh: _refreshProducts,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Banner destaque
              Container(
                margin: const EdgeInsets.all(16),
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: AssetImage(
                        'assets/imagens/baners/imagem1.png'), // banner local
                    fit: BoxFit.cover,
                  ),
                ),
                alignment: Alignment.center,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                          return ProductCard(
                            product: product,
                            onAddToCart: () => _addToCart(product),
                            onLongPress: () => _showProductDetails(product),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 24),

              // Footer simples
              Container(
                width: double.infinity,
                color: Colors.grey[100],
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/imagens/LogoFeiraGreen.png',
                      height: 40,
                      color: const Color(0xFF2E7D32),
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
      ),
      backgroundColor: Colors.grey[50],
    );
  }
}
