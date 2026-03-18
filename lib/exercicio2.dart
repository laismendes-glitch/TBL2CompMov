import 'package:flutter/material.dart';

class Exercicio2 extends StatefulWidget {
  const Exercicio2({super.key});

  @override
  State<Exercicio2> createState() => _Exercicio2State();
}

class _Exercicio2State extends State<Exercicio2> {
  bool _aumentado = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercício 2 - Ícone Animado'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: _aumentado ? 150 : 60,
              height: _aumentado ? 150 : 60,
              child: FittedBox(
                child: Icon(
                  Icons.favorite,
                  color: _aumentado ? Colors.red : Colors.teal,
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _aumentado = !_aumentado;
                });
              },
              child: Text(_aumentado ? 'Diminuir' : 'Aumentar'),
            ),
          ],
        ),
      ),
    );
  }
}
