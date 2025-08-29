import 'package:meu_projeto_integrador/database/seed_data.dart';

void main() async {
  print('🌱 Iniciando seed do banco de dados...');
  
  // Opcional: limpar o banco antes de popular
  // await SeedData.resetDatabase();
  
  // Popular o banco com dados de exemplo
  await SeedData.seedDatabase();
  
  print('✅ Seed concluído!');
}
