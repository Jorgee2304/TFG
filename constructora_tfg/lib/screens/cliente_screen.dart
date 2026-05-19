import 'package:flutter/material.dart';

class ClienteScreen extends StatelessWidget {
  const ClienteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panel del Cliente")),
      body: const Center(child: Text("Bienvenido, aquí verás el progreso de tu obra")),
    );
  }
}