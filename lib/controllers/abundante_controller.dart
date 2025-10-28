import '../models/abundante_model.dart';

class AbundanteController {
  String verificar(String input) {
    if (input.isEmpty) {
      return 'Por favor ingrese un número entero positivo';
    }

    final n = int.tryParse(input);
    if (n == null || n <= 0) {
      return 'Ingrese un entero positivo válido';
    }

    final modelo = AbundanteModel(n);
    final suma = modelo.sumaDivisoresPropios();

    return (suma > n)
        ? ' $n es ABUNDANTE.\nSuma de divisores propios = $suma > $n'
        : ' $n NO es abundante.\nSuma de divisores propios = $suma ≤ $n';
  }
}
