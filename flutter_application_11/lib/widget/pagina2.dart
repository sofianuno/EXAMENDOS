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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.Datos2}")),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(15),
          child: Card(
            elevation: 18,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(5),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: double.infinity),
                    SizedBox(
                      width: double.infinity,
                      child: TextField(
                        controller: edad,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^[0-9]+$'),
                          ),
                        ],
                        decoration: InputDecoration(
                          labelText: 'Escribe un numero',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(width: double.infinity),
                    SizedBox(
                      width: double.infinity,
                      child: TextField(
                        controller: telefono,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^[0-9]+$'),
                          ),
                        ],
                        decoration: InputDecoration(
                          labelText: 'Escribe un telefono',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Aceptar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
