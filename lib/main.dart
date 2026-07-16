import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key}); // Corregido: Convertido a super parámetro

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Flutter',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF17171C),
      ),
      home: const CalculadoraHome(),
    );
  }
}

class CalculadoraHome extends StatefulWidget {
  const CalculadoraHome({super.key}); // Corregido: Convertido a super parámetro

  @override
  State<CalculadoraHome> createState() =>
      _CalculadoraHomeState(); // Corregido: Evita el uso de tipo privado en la API pública
}

class _CalculadoraHomeState extends State<CalculadoraHome> {
  String _pantalla = '0';
  double _primerNumero = 0;
  double _segundoNumero = 0;
  String _operacion = '';
  bool _comenzarNuevoNumero = true;

  void _presionarNumero(String digito) {
    setState(() {
      if (_pantalla == '0' || _pantalla == 'Error' || _comenzarNuevoNumero) {
        _pantalla = digito;
        _comenzarNuevoNumero = false;
      } else {
        _pantalla += digito;
      }
    });
  }

  void _presionarDecimal() {
    setState(() {
      if (_comenzarNuevoNumero) {
        _pantalla = '0.';
        _comenzarNuevoNumero = false;
        return;
      }
      if (!_pantalla.contains('.')) {
        _pantalla += '.';
      }
    });
  }

  void _seleccionarOperacion(String op) {
    setState(() {
      if (_pantalla == 'Error') return;
      _primerNumero = double.tryParse(_pantalla) ?? 0;
      _operacion = op;
      _comenzarNuevoNumero = true;
    });
  }

  void _calcularResultado() {
    if (_operacion.isEmpty || _comenzarNuevoNumero) return;

    setState(() {
      _segundoNumero = double.tryParse(_pantalla) ?? 0;
      double resultado = 0;

      switch (_operacion) {
        case '+':
          resultado = _primerNumero + _segundoNumero;
          break;
        case '-':
          resultado = _primerNumero - _segundoNumero;
          break;
        case '*':
          resultado = _primerNumero * _segundoNumero;
          break;
        case '/':
          if (_segundoNumero == 0) {
            _pantalla = 'Error';
            _operacion = '';
            _comenzarNuevoNumero = true;
            return;
          }
          resultado = _primerNumero / _segundoNumero;
          break;
      }

      if (resultado % 1 == 0) {
        _pantalla = resultado.toInt().toString();
      } else {
        _pantalla = resultado.toString();
      }

      _operacion = '';
      _comenzarNuevoNumero = true;
    });
  }

  void _limpiar() {
    setState(() {
      _pantalla = '0';
      _primerNumero = 0;
      _segundoNumero = 0;
      _operacion = '';
      _comenzarNuevoNumero = true;
    });
  }

  Widget _crearBoton({
    required String texto,
    required Color colorFondo,
    required Color colorTexto,
    required VoidCallback alPresionar,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorFondo,
            foregroundColor: colorTexto,
            padding: const EdgeInsets.symmetric(vertical: 22.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24.0),
            ),
            elevation: 2,
          ),
          onPressed: alPresionar,
          child: Text(
            texto,
            style: const TextStyle(
              fontSize: 28.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 32.0),
                child: Text(
                  _pantalla,
                  style: const TextStyle(
                    fontSize: 72.0,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      _crearBoton(
                        texto: 'AC',
                        colorFondo: const Color(0xFFA5A5A5),
                        colorTexto: Colors.black,
                        alPresionar: _limpiar,
                      ),
                      const SizedBox(width: 10),
                      _crearBoton(
                        texto: '/',
                        colorFondo: const Color(0xFFFF9F0A),
                        colorTexto: Colors.white,
                        alPresionar: () => _seleccionarOperacion('/'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _crearBoton(
                        texto: '7',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('7'),
                      ),
                      _crearBoton(
                        texto: '8',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('8'),
                      ),
                      _crearBoton(
                        texto: '9',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('9'),
                      ),
                      _crearBoton(
                        texto: 'x',
                        colorFondo: const Color(0xFFFF9F0A),
                        colorTexto: Colors.white,
                        alPresionar: () => _seleccionarOperacion('*'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _crearBoton(
                        texto: '4',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('4'),
                      ),
                      _crearBoton(
                        texto: '5',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('5'),
                      ),
                      _crearBoton(
                        texto: '6',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('6'),
                      ),
                      _crearBoton(
                        texto: '-',
                        colorFondo: const Color(0xFFFF9F0A),
                        colorTexto: Colors.white,
                        alPresionar: () => _seleccionarOperacion('-'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _crearBoton(
                        texto: '1',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('1'),
                      ),
                      _crearBoton(
                        texto: '2',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('2'),
                      ),
                      _crearBoton(
                        texto: '3',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: () => _presionarNumero('3'),
                      ),
                      _crearBoton(
                        texto: '+',
                        colorFondo: const Color(0xFFFF9F0A),
                        colorTexto: Colors.white,
                        alPresionar: () => _seleccionarOperacion('+'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          margin: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF333333),
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 22.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24.0),
                              ),
                            ),
                            onPressed: () => _presionarNumero('0'),
                            child: const Padding(
                              // Corregido: El padding ahora se aplica correctamente usando el widget Padding en lugar de un parámetro inexistente en Align
                              padding: EdgeInsets.only(left: 30.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '0',
                                  style: TextStyle(
                                    fontSize: 28.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      _crearBoton(
                        texto: '.',
                        colorFondo: const Color(0xFF333333),
                        colorTexto: Colors.white,
                        alPresionar: _presionarDecimal,
                      ),
                      _crearBoton(
                        texto: '=',
                        colorFondo: const Color(0xFFFF9F0A),
                        colorTexto: Colors.white,
                        alPresionar: _calcularResultado,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
