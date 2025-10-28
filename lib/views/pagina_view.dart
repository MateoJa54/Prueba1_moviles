import 'package:flutter/material.dart';
import '../widgets/moleculas/numero_form.dart';
import '../controllers/abundante_controller.dart';

class PaginaView extends StatefulWidget {
  const PaginaView({super.key});

  @override
  State<PaginaView> createState() => _PaginaViewState();
}

class _PaginaViewState extends State<PaginaView> {
  final controller = AbundanteController();
  final numeroCtrl = TextEditingController();

  void _verificar() {
    final resultado = controller.verificar(numeroCtrl.text);
    Navigator.pushNamed(context, '/resultado', arguments: resultado);
  }

  @override
  void dispose() {
    numeroCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Número Abundante')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: NumeroForm(controller: numeroCtrl, onPressed: _verificar),
      ),
    );
  }
}
