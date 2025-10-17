import 'package:flutter/material.dart';

class pagina1 extends StatefulWidget {
  const pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<pagina1> {
  final _llave = GlobalKey<FormState>();
  final TextEditingController nombre = TextEditingController();
  final TextEditingController paterno = TextEditingController();
  final TextEditingController materno = TextEditingController();
  void validar() {
    if (_llave.currentState?.validate() ?? false) {
      String n = nombre.text;
      String p = paterno.text;
      String m = materno.text;
      print(n);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Datos Incorrectos')));
    }
  }

  @override
  void initState() {
    super.initState();
     = "nombre,paterno,materno ${widget.nombre}";
  }

  String? _validarnombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final exp = RegExp(r'^[a-zA-Z\s]+$'); // validacion de letras
    if (!exp.hasMatch(value)) {
      return 'solo la inicial con mayuscula y las demas en minusculas';
    }
    return null;
  }

  String? _validarpaterno(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final exp = RegExp(r'^[a-zA-Z\s]+$'); // validacion de letras
    if (!exp.hasMatch(value)) {
      return 'solo la inicial con mayuscula y las demas en minusculas';
    }
    return null;
  }

  String? _validarmaterno(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    final exp = RegExp(r'^[a-zA-Z\s]+$'); // validacion de letras
    if (!exp.hasMatch(value)) {
      return 'solo la inicial con mayuscula y las demas en minusculas';
    }
    return null;
  }

 

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('EXAMEN PARCIAL 2'),
        backgroundColor: const Color.fromARGB(255, 207, 133, 177),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(child: Text(cad, style: TextStyle(fontSize: 24))),
            Expanded(
              flex: 4,
              child: Form(
                key: _llave, // para poder cambiarlos a textformfield
                child: Column(
                  children: [
                    TextFormField(
                      controller: nombre,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarnombre,
                    ),
                    TextFormField(
                      controller: paterno,
                      decoration: const InputDecoration(
                        labelText: 'Apellido paterno',
                        border: OutlineInputBorder(),
                      ),
                      validator: _validarpaterno,
                    ),
                    TextFormField(
                      controller: materno,
                      decoration: const InputDecoration(
                        labelText: 'Telefono',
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
