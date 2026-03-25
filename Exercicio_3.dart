// Exercício 3: Sequência de Operações Assíncronas.

Future<String> autenticar() async {
  await Future.delayed(Duration(seconds: 1));
  return 'token_secreto_123';
}

Future<Map<String, dynamic>> buscarPerfil(String token) async {
  await Future.delayed(Duration(seconds: 1));
  return {'id': 99, 'nome': 'João', 'token': token};
}

Future<List<String>> buscarPedidos(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  return ['Teclado Mecânico', 'Rato Sem Fios'];
}

void main() async {
  try {
    print('Iniciando processo...');
    final token = await autenticar();
    final perfil = await buscarPerfil(token);
    final pedidos = await buscarPedidos(perfil['id']);
    
    print('Processo concluído! Pedidos do utilizador ${perfil['nome']}: $pedidos');
  } catch (e) {
    print('Ocorreu um erro na sequência: $e');
  }
}