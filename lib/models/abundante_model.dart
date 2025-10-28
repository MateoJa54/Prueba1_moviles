class AbundanteModel {
  final int n;

  AbundanteModel(this.n);

  // Suma de divisores propios
  int sumaDivisoresPropios() {
    int suma = 0;
    for (int i = 1; i < n; i++) {
      if (n % i == 0) {
        suma += i;
      }
    }
    return suma;
  }

  // Si es abudante
  bool esAbundante() {
    if (n <= 0) return false;
    return sumaDivisoresPropios() > n;
  }
}
