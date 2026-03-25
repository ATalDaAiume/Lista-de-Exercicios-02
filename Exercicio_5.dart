// Exercício 5: Timeout e Cancelamento.

import 'dart:async';

Future<String> buscarDadosLentos() async {
  await Future.delayed(Duration(seconds: 5)); // Demora 5 segundos
  return 'Dados cruciais carregados';
}

void main() async {
  try {
    print('Iniciando requisição...');
    // Estipula um limite de 3 segundos
    final resultado = await buscarDadosLentos().timeout(Duration(seconds: 3));
    print(resultado);
  } on TimeoutException {
    print('Operação demorou muito! A requisição foi cancelada.');
  } catch (e) {
    print('Erro inesperado: $e');
  }
}