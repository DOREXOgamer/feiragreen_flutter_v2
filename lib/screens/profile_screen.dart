import 'package:flutter/material.dart';
import 'package:meu_projeto_integrador/database/database_helper.dart';
import 'package:meu_projeto_integrador/screens/login_screen.dart';
import 'package:meu_projeto_integrador/screens/product_management_screen.dart';

class ProfileScreen extends StatefulWidget {
  final Map<String, dynamic> user;

  const ProfileScreen({Key? key, required this.user}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nomeController;
  String? _imagemPerfil;

  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController(text: widget.user['nome']);
    _imagemPerfil = widget.user['imagemPerfil'];
  }

  Future<void> _salvarAlteracoes() async {
    final updatedUser = {
      'id': widget.user['id'],
      'nome': _nomeController.text.trim(),
      'email': widget.user['email'],
      'senha': widget.user['senha'],
      'imagemPerfil': _imagemPerfil,
    };
    await DatabaseHelper.instance.updateUser(updatedUser);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alterações salvas com sucesso')),
    );
  }

  Future<void> _excluirConta() async {
    await DatabaseHelper.instance.deleteUser(widget.user['id']);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  void _sair() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  void _gerenciarProdutos() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductManagementScreen(userId: widget.user['id']),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Perfil'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Informações Pessoais
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Informações Pessoais',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _imagemPerfil != null
                            ? NetworkImage(_imagemPerfil!)
                            : null,
                        child: _imagemPerfil == null
                            ? const Icon(Icons.person, size: 50)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          // Implementar alteração de foto
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                        ),
                        child: const Text('Alterar foto'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _nomeController,
                      decoration: const InputDecoration(
                        labelText: 'Nome Completo',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _salvarAlteracoes,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        minimumSize: const Size.fromHeight(40),
                      ),
                      child: const Text('Salvar Alterações'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Gerenciar Conta
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'Gerenciar Conta',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: _gerenciarProdutos,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32),
                          ),
                          child: const Text('Meus Produtos'),
                        ),
                        ElevatedButton(
                          onPressed: _sair,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                          ),
                          child: const Text('Sair'),
                        ),
                        ElevatedButton(
                          onPressed: _excluirConta,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          child: const Text('Excluir Conta'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
