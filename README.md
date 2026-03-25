![Atividade](https://img.shields.io/badge/atividade-Dart-blue)

# ✨ Exercícios em Dart
> Resolução de Atividade – Análise e Desenvolvimento de Sistemas | 5ª Fase

Repositório criado para armazenar as **respostas da atividade prática** em **Dart**, solicitada no contexto da disciplina de Desenvolvimento para Dispositivos Móveis na Faculdade Senac Joinville. 

## 📚 Sobre

Estes códigos representam a resolução completa dos 12 exercícios práticos sobre programação assíncrona propostos no material da disciplina. O objetivo da atividade foi aplicar na prática os conceitos avançados da linguagem base do Flutter, focando especificamente em **Future, async/await, Stream e null safety avançado**, abordando:

- ⏳ **Futures e async/await**: Simulação de chamadas de API, conversão de `.then()` para sintaxe moderna, execução sequencial e tratamento de erros com `try/catch`.
- ⚡ **Paralelismo e Controle**: Uso de `Future.wait()` para executar múltiplas requisições simultaneamente e cancelamento de operações lentas com `.timeout()`.
- 🌊 **Streams (Fluxos de Dados)**: Criação de contadores assíncronos com `async*` e `yield`, simulação de eventos usando `StreamController` e transformação de fluxos com `.where()`, `.map()` e `.take()`.
- 📡 **Broadcast e Debounce**: Implementação de múltiplos ouvintes num mesmo fluxo via `StreamController.broadcast()` e controle de inatividade de eventos (debounce).
- 🛡️ **Null Safety Avançado**: Uso adequado de operadores como `?.`, `??` e `!` no resgate de informações simuladas de cache ou API.

Cada ficheiro foi desenvolvido separadamente para entregar a resposta exata de cada uma das questões listadas na "Lista de Exercícios 02 - Aula 03".

## 📂 Conteúdo

| 📄 Ficheiro            | 🧠 O que faz                                                                                                                                                             |
|------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `Exercicio_1.dart`     | 🌐 **Resolução 1:** Simula uma chamada de API usando `Future.delayed` para retornar um nome de usuário após um atraso, consumindo com `.then()`.                                |
| `Exercicio_2.dart`     | 🔄 **Resolução 2:** Converte a chamada anterior para `async/await` e adiciona o tratamento de exceções com blocos `try/catch`.                                                  |
| `Exercicio_3.dart`     | 🔗 **Resolução 3:** Executa uma sequência de três operações assíncronas (autenticar, buscar perfil e buscar pedidos) onde cada uma depende do resultado da etapa anterior.      |
| `Exercicio_4.dart`     | ⚡ **Resolução 4:** Realiza múltiplas requisições paralelas simultâneas (produtos, categorias, promoções e destaques) utilizando o `Future.wait()`.                             |
| `Exercicio_5.dart`     | ⏱️ **Resolução 5:** Implementa cancelamento em uma chamada lenta da API utilizando `.timeout()` e trata corretamente a `TimeoutException`.                                  |
| `Exercicio_6.dart`     | 🔢 **Resolução 6:** Retorna um `Stream<int>` utilizando as palavras-chave `async*` e `yield` para emitir um contador numérico em intervalos regulares.                              |
| `Exercicio_7.dart`     | 💬 **Resolução 7:** Utiliza um `StreamController` com o método `sink.add()` para simular o recebimento progressivo de mensagens de um chat.                                 |
| `Exercicio_8.dart`     | 🔀 **Resolução 8:** Filtra e manipula valores de um Stream utilizando métodos em cadeia como `.where()`, `.map()` e `.take()`.                                                      |
| `Exercicio_9.dart`     | 📡 **Resolução 9:** Demonstra o uso do `StreamController.broadcast()` para permitir que múltiplos listeners processem os mesmos dados simultaneamente.                          |
| `Exercicio_10.dart`    | 🖱️ **Resolução 10:** Simula eventos de interação do usuário contínuos e implementa a técnica de "debounce" (esperando um tempo de inatividade para processar o evento).     |
| `Exercicio_11.dart`    | 🛡️ **Resolução 11:** Implementa lógica de cache local integrando chamadas `Future` e o uso rigoroso dos operadores de Null Safety (`?.`, `??`, e `!`).                              |
| `Exercicio_12.dart`    | 📊 **Resolução 12:** Projeto Integrador (Dashboard) que une autenticação, paralelismo de KPIs com `Future.wait`, atualizações em tempo real com Stream e Null Safety. |

## 🛠️ Tecnologias Utilizadas

- Linguagem **Dart**
- **DartPad** / Ambiente Local (Terminal/IDE)

## 📝 Observações

Este repositório contém exclusivamente as entregas dos exercícios da Lista 02, focada inteiramente em **Programação Assíncrona**. O foco central é demonstrar o domínio sobre controle de fluxos de tempo (Futures e Streams) para aplicações que interagem com dados externos. 🚀
