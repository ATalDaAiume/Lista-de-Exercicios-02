// Exercício 7: StreamController - Chat Simulado.

import 'dart:async';

void main() async {
  final controller = StreamController<String>();

  // Listener que recebe as mensagens
  controller.stream.listen(
    (mensagem) => print('Nova Mensagem: $mensagem'),
    onDone: () => print('--- Fim do Chat ---'),
  );

  // Inserindo dados no fluxo
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    controller.sink.add('Olá! Esta é a mensagem $i');
  }

  // É boa prática fechar sempre o controller quando já não for necessário
  controller.close();
}