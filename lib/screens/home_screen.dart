import 'package:controle_financeiro/widgets/sidebar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controle Financeiro')),
      drawer: const Sidebar(),
      body: const Center(
        child: Text(
          'Bem-Vindo ao seu controle financeiro!',
          style: TextStyle(fontSize: 18.0),
        ),
      ),
    );
  }
}
