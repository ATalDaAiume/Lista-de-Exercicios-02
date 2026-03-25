// Exercício 9: Broadcast Stream.

import 'dart:async';

void main() {
  final controller = StreamController<int>.broadcast();

  // Listener 1: Imprime diretamente
  controller.stream.listen((n) => print('L1 (Imprimir): Chegou $n'));

  // Listener 2: Faz a contagem de elementos recebidos
  int qtdRecebida = 0;
  controller.stream.listen((n) {
    qtdRecebida++;
    print('L2 (Contagem): Já recebemos $qtdRecebida números');
  });

  // Listener 3: Calcula a soma acumulada
  int soma = 0;
  controller.stream.listen((n) {
    soma += n;
    print('L3 (Acumulado): Soma total é $soma');
  });

  for (int i = 1; i <= 10; i++) {
    controller.sink.add(i);
  }

  controller.close();
}