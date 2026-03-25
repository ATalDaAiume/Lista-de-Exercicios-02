// Exercício 8: Transformando Streams.

Stream<int> numerosStream() async* {
  for (int i = 1; i <= 20; i++) {
    yield i;
  }
}

void main() {
  numerosStream()
      .where((n) => n % 2 == 0) // Deixa passar apenas pares
      .map((n) => n * 2)        // Multiplica o número por 2
      .take(5)                  // Pára após emitir os primeiros 5 elementos com sucesso
      .listen((n) => print('Valor processado: $n'));
}