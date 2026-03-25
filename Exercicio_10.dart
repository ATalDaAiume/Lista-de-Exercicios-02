// Exercício 10: Stream de Eventos do Usuário (Debounce).

import 'dart:async';

void main() {
  final controller = StreamController<String>();
  Timer? debounceTimer;

  // Emissor - Simulando vários cliques rápidos a cada 500ms
  Timer.periodic(Duration(milliseconds: 500), (timer) {
    if (timer.tick > 5) {
      timer.cancel();
      controller.close();
      return;
    }
    print('+++ Clique disparado no ecrã (Tick ${timer.tick}) +++');
    controller.sink.add('Evento ${timer.tick}');
  });

  // Ouvinte - Implementação manual do Debounce
  controller.stream.listen((evento) {
    // Cancela o timer anterior se ainda estiver a contar
    if (debounceTimer?.isActive ?? false) {
      debounceTimer!.cancel();
    }
    
    // Inicia um novo timer de inatividade (1 segundo)
    debounceTimer = Timer(Duration(seconds: 1), () {
      print('>>>>> Ação Processada após inatividade: $evento');
    });
  });
}