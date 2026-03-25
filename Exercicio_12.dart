// Exercício 12: Projeto Integrador - Dashboard Assíncrono.

import 'dart:async';

// 1. Autenticação (Future simples)
Future<String?> autenticarUsuario(String usuario) async {
  await Future.delayed(Duration(seconds: 1));
  if (usuario == 'admin') return 'token_autenticado_777';
  throw Exception('Acesso Negado');
}

// 2. Busca paralela (Future.wait)
Future<Map<String, dynamic>> buscarKpis() async {
  await Future.delayed(Duration(seconds: 2));
  return {'ativos': 42, 'receita': 1500.50};
}

Future<List<String>> buscarNotificacoes() async {
  await Future.delayed(Duration(seconds: 2));
  return ['Mensagem nova', 'Atualização disponível'];
}

// 3. Atualizações em tempo real (Stream)
Stream<String> statusSincronizacao() async* {
  yield 'A iniciar sincronização...';
  await Future.delayed(Duration(seconds: 1));
  yield 'A transferir dados...';
  await Future.delayed(Duration(seconds: 1));
  yield 'Dashboard Atualizado!';
}

void main() async {
  print('--- A CARREGAR SISTEMA ---');
  try {
    // Passo 1: Autenticar
    final token = await autenticarUsuario('admin');
    print('Login efetuado com sucesso. (Token: ${token?.substring(0,5)}...)');

    // Passo 2: Paralelismo
    print('A obter métricas do Dashboard...');
    final resultados = await Future.wait([
      buscarKpis(),
      buscarNotificacoes()
    ]);

    final kpis = resultados as Map<String, dynamic>?;
    final notificacoes = resultados[12] as List<String>?;

    // Passo 4: Uso de Null Safety no consumo de dados
    print('KPIs -> Ativos: ${kpis?['ativos']}, Receita: €${kpis?['receita']}');
    print('Avisos -> Você tem ${notificacoes?.length ?? 0} notificações por ler.');

    // Passo 3: Stream Escutador
    print('--- ESTADO EM TEMPO REAL ---');
    await for (var status in statusSincronizacao()) {
      print('[Servidor]: $status');
    }

  } catch (e) {
    print('ERRO FATAL: $e');
  }
}