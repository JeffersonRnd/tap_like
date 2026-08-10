import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TapLike',
      debugShowCheckedModeBanner: false,
      home: const ContadorPage(),
    );
  }
}

class ContadorPage extends StatefulWidget {
  const ContadorPage({super.key});

  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int _contador = 0;
  bool _esFavorito = false;

  void _incrementar() => setState(() => _contador++);
  void _decrementar() => setState(() => _contador = _contador > 0 ? _contador - 1 : 0);
  void _toggleFavorito() => setState(() => _esFavorito = !_esFavorito);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TapLike')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              iconSize: 60,
              icon: Icon(
                _esFavorito ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: _toggleFavorito,
            ),
            const SizedBox(height: 20),
            Text('Contador: $_contador', style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: _decrementar, child: const Text('-')),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: _incrementar, child: const Text('+')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}