import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MeuAppJokenpo());
}

class MeuAppJokenpo extends StatelessWidget {
  const MeuAppJokenpo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(

        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      home: const TelaEscolhaUsuario(),
    );
  }
}

class TelaEscolhaUsuario extends StatelessWidget {
  const TelaEscolhaUsuario({super.key});

  void _fazerJogada(BuildContext context, String escolhaUsuario) {
    var opcoes = ["✊", "✋", "✌️"];
    var numeroSorteado = Random().nextInt(3);
    var escolhaDoApp = opcoes[numeroSorteado];

    String resultado;
    String caminhoImagem;


    if ((escolhaUsuario == "✊" && escolhaDoApp == "✌️") ||
        (escolhaUsuario == "✌️" && escolhaDoApp == "✋") ||
        (escolhaUsuario == "✋" && escolhaDoApp == "✊")) {
      resultado = "Você ganhou! 🎉";
      caminhoImagem = "assets/vitoria.png";
    } else if (escolhaUsuario == escolhaDoApp) {
      resultado = "Empatou! 🤝";
      caminhoImagem = "assets/empate.png";
    } else {
      resultado = "Você perdeu! 😢";
      caminhoImagem = "assets/derrota.png";
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TelaResultado(
          escolhaUsuario: escolhaUsuario,
          escolhaDoApp: escolhaDoApp,
          resultado: resultado,
          caminhoImagem: caminhoImagem,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TELA DE ESCOLHA"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Pedra, Papel, Tesoura",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Faça sua jogada!",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => _fazerJogada(context, "✊"),
                  child: const OpcaoBotao(texto: "✊"),
                ),
                GestureDetector(
                  onTap: () => _fazerJogada(context, "✋"),
                  child: const OpcaoBotao(texto: "✋"),
                ),
                GestureDetector(
                  onTap: () => _fazerJogada(context, "✌️"),
                  child: const OpcaoBotao(texto: "✌️"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Toque em uma opção", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class TelaResultado extends StatelessWidget {
  final String escolhaUsuario;
  final String escolhaDoApp;
  final String resultado;
  final String caminhoImagem;

  const TelaResultado({
    super.key,
    required this.escolhaUsuario,
    required this.escolhaDoApp,
    required this.resultado,
    required this.caminhoImagem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TELA DE RESULTADO"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Pedra, Papel, Tesoura",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const Text("Escolha do APP", style: TextStyle(fontSize: 18)),
              OpcaoBotao(texto: escolhaDoApp),

              const Text("Sua Escolha", style: TextStyle(fontSize: 18)),
              OpcaoBotao(texto: escolhaUsuario),

              Flexible(
                child: Image.asset(
                  caminhoImagem,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),

              Text(
                resultado,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                child: const Text("Jogar novamente"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class OpcaoBotao extends StatelessWidget {
  final String texto;

  const OpcaoBotao({super.key, required this.texto});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[400]!, width: 2),
      ),
      child: Center(
        child: Text(
          texto,
          style: const TextStyle(fontSize: 45),
        ),
      ),
    );
  }
}