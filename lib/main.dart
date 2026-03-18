import 'package:flutter/material.dart';
import 'exercicio1.dart';
import 'exercicio2.dart';
import 'exercicio3.dart';
import 'exercicio4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercícios de Animações',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercícios - Animações Flutter'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(
            context,
            'Exercício 1',
            'AnimatedContainer - Cor e Altura',
            Icons.color_lens,
            Colors.deepPurple,
            const Exercicio1(),
          ),
          _buildMenuItem(
            context,
            'Exercício 2',
            'AnimatedContainer - Ícone Animado',
            Icons.favorite,
            Colors.teal,
            const Exercicio2(),
          ),
          _buildMenuItem(
            context,
            'Exercício 3',
            'AnimatedOpacity - Mostrar/Esconder Texto',
            Icons.visibility,
            Colors.indigo,
            const Exercicio3(),
          ),
          _buildMenuItem(
            context,
            'Exercício 4',
            'AnimatedContainer - Card Expansível',
            Icons.expand,
            Colors.green,
            const Exercicio4(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String titulo,
    String subtitulo,
    IconData icone,
    Color cor,
    Widget tela,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: cor,
          child: Icon(icone, color: Colors.white),
        ),
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitulo),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => tela),
          );
        },
      ),
    );
  }
}
