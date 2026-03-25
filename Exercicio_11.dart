// Exercício 11: Operadores Null Safety em Async.

Map<String, String> cache = {'tema': 'Escuro'};

Future<String?> buscarDaAPI(String chave) async {
  await Future.delayed(Duration(seconds: 1));
  if (chave == 'idioma') return 'pt-PT';
  return null; // Simula que a chave não existe na API
}

Future<String?> buscarConfiguracao(String chave) async {
  // Retorna do cache, caso contrário busca na API (??)
  return cache[chave] ?? await buscarDaAPI(chave);
}

void main() async {
  // 1. Acesso a um objeto que pode ser nulo sem gerar erro (?.)
  String? tema = await buscarConfiguracao('tema');
  print('Tamanho da string do tema: ${tema?.length}');

  // 2. Acesso assertivo forçando a leitura (!) - use com precaução
  String? idioma = await buscarConfiguracao('idioma');
  print('Idioma principal: ${idioma!}');

  // 3. Acesso nulo devolvido
  String? alerta = await buscarConfiguracao('alertas');
  print('Configuração de alertas: ${alerta ?? 'Padrão (Inativo)'}');
}