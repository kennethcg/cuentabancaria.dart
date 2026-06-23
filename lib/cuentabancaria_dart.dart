class CuentaBancaria {
  // Atributos privados
  final String _titular;
  final String _numeroCuenta;
  double _saldo;

  // Constructor
  CuentaBancaria(this._titular, this._numeroCuenta, this._saldo);

  // Getters
  String get titular => _titular;
  String get numeroCuenta => _numeroCuenta;
  double get saldo => _saldo;

  // Depositar
  void depositar(double monto) {
    if (monto > 0) {
      _saldo += monto;
      print("Depósito realizado correctamente.");
    } else {
      print("Error: El monto debe ser mayor que cero.");
    }
  }

  // Retirar
  void retirar(double monto) {
    if (monto <= 0) {
      print("Error: El monto debe ser mayor que cero.");
    } else if (monto <= _saldo) {
      _saldo -= monto;
      print("Retiro realizado correctamente.");
    } else {
      print("Fondos insuficientes.");
    }
  }

  // Mostrar información
  void mostrarDatos() {
    print("\n===== DATOS DE LA CUENTA =====");
    print("Titular: $_titular");
    print("Número de cuenta: $_numeroCuenta");
    print("Saldo actual: \$$_saldo");
  }
}
