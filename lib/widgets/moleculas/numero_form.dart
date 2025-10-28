import 'package:flutter/material.dart';
import '../atoms/input_numero.dart';
import '../atoms/boton_calcular.dart';

class NumeroForm extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onPressed;
  const NumeroForm({
    super.key,
    required this.controller,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InputNumero(
          controller: controller,
          label: 'Ingrese un entero positivo',
        ),
        const SizedBox(height: 20),
        BotonCalcular(onPressed: onPressed),
      ],
    );
  }
}
