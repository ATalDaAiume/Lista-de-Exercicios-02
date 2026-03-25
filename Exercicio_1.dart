// Exercício 1: Simulando Chamada de API.

void main() {
  print('Buscando utilizador...');
  buscarUsuario().then((nome) {
    print('Usuário encontrado: $nome');
  });
}

Future<String> buscarUsuario() {
  // Simula um atraso de 2 segundos antes de retornar a string
  return Future.delayed(Duration(seconds: 2), () => 'Eloize Aiume');
}