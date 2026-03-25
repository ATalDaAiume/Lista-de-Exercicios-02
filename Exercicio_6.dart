// Exercício 6: Stream Simples - Contador.

Stream<int> contadorStream() async* {
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

void main() {
  print('Iniciando contador via Stream:');
  contadorStream().listen((numero) {
    print('Recebido: $numero');
  });
}