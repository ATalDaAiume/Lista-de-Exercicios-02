// Exercício 2: Convertendo .then() para async/await.

import 'dart:math';

Future<String> buscarUsuario() async {
  await Future.delayed(Duration(seconds: 2));
  // Simula um erro ocorrendo 50% das vezes
  if (Random().nextBool()) throw Exception('Falha na comunicação com o servidor.');
  return 'Maria Silva';
}

void main() async {
  print('Buscando utilizador...');
  try {
    String nome = await buscarUsuario();
    print('Usuário encontrado: $nome');
  } catch (erro) {
    print('Erro capturado: $erro');
  }
}