import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_11/widget/pagina2.dart';

class pagina1 extends StatefulWidget {
  const pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<pagina1> {
  final nombre = TextEditingController();
  final paterno = TextEditingController();
  final materno = TextEditingController();
  void validar() {
    String n = nombre.text;
    String p = paterno.text;
    String m = materno.text;
    final String datos = nombre.text + " " + paterno.text + " " + materno.text;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pagina2(Datos2: datos)),
    );
    if (n.isNotEmpty && p.isNotEmpty && m.isNotEmpty) {
      print(datos);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error datos mal')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EXAMEN 2'),
        backgroundColor: Colors.purpleAccent,
      ),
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
                      controller: nombre,
                      decoration: const InputDecoration(
                        labelText: 'Escribe un Nombre',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarnombre,
                    ),
                    TextFormField(
                      controller: paterno,
                      decoration: const InputDecoration(
                        labelText: 'Escribe un Apellido',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarpaterno,
                    ),
                    TextFormField(
                      controller: materno,
                      decoration: const InputDecoration(
                        labelText: 'Escribe un Apellido',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarmaterno,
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

String? _validarnombre(String? value) {
  if (value == null || value.isEmpty) {
    return 'Escribe un nombre';
  }
  final exp = RegExp(r'^[a-zA-Z]+$'); // validacion de letras
  if (!exp.hasMatch(value)) {
    return 'Ingresa solo letras';
  }
  return null;
}

String? _validarpaterno(String? value) {
  if (value == null || value.isEmpty) {
    return 'Escribe un apellido paterno';
  }
  final exp = RegExp(r'^[a-zA-Z]+$'); // validacion de letras
  if (!exp.hasMatch(value)) {
    return 'Ingresa solo letras';
  }
  return null;
}

String? _validarmaterno(String? value) {
  if (value == null || value.isEmpty) {
    return 'Escribe un apellido materno';
  }
  final exp = RegExp(r'^[a-zA-Z]+$'); // validacion de letras
  if (!exp.hasMatch(value)) {
    return 'Ingresa solo letras';
  }
  return null;
}
