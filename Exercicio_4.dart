// Exercício 4: Future.wait - Requisições Paralelas.

Future<String> buscarProdutos() async { await Future.delayed(Duration(seconds: 2)); return 'Produtos'; }
Future<String> buscarCategorias() async { await Future.delayed(Duration(seconds: 2)); return 'Categorias'; }
Future<String> buscarPromocoes() async { await Future.delayed(Duration(seconds: 2)); return 'Promoções'; }
Future<String> buscarDestaques() async { await Future.delayed(Duration(seconds: 2)); return 'Destaques'; }

void main() async {
  final inicio = DateTime.now();

  print('A buscar dados em paralelo...');
  final resultados = await Future.wait([
    buscarProdutos(),
    buscarCategorias(),
    buscarPromocoes(),
    buscarDestaques(),
  ]);

  final fim = DateTime.now();
  print('Resultados carregados: $resultados');
  print('Tempo total de execução: ${fim.difference(inicio).inSeconds} segundos');
}