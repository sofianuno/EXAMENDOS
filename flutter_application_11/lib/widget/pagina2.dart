import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class pagina2 extends StatefulWidget {
  final String Datos2;

  const pagina2({super.key, required this.Datos2});

  @override
  State<StatefulWidget> createState() {
    return clase2();
  }
}

class clase2 extends State<pagina2> {
  final edad = TextEditingController();
  final telefono = TextEditingController();
  void validar() {
    String nu = edad.text;
    String t = telefono.text;
    final String info = edad.text + " " + telefono.text;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pagina2(Datos2: info)),
    );
    if (nu.isNotEmpty && t.isNotEmpty) {
      print(info);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error datos mal')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.Datos2}")),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: Form(
                child: Column(
                  children: [
                    TextFormField(
                      controller: edad,
                      decoration: const InputDecoration(
                        labelText: 'Escribe una Edad',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validaredad,
                    ),
                    TextFormField(
                      controller: telefono,
                      decoration: const InputDecoration(
                        labelText: 'Escribe un Telefono',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validartelefono,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: validar,
                    child: Text('Aceptar'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String? _validaredad(String? value) {
  if (value == null || value.isEmpty) {
    return 'Escribe una edad';
  }
  final exp = RegExp(r'^[0-9]+$'); // validacion de numeros
  if (!exp.hasMatch(value)) {}
  if (value.length == 3) {
    return 'Ingresa solo numeros con longitud de 3';
  }
  return null;
}

String? _validartelefono(String? value) {
  if (value == null || value.isEmpty) {
    return 'Escribe un telefono';
  }
  final exp = RegExp(r'^[0-9]+$'); // validacion para telefono
  if (!exp.hasMatch(value)) {}
  if (value.length == 10) {
    return 'Ingresa solo numeros con longitud de 10';
  }
  return null;
}
