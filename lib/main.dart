import 'package:flutter/material.dart';
import 'paginas/lista_contatos_pagina.dart';
import 'paginas/form_contato_pagina.dart';
import 'paginas/editar_contato_pagina.dart';
import 'modelos/contato.dart';

void main() => runApp(const MeuApp());

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Contatos',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const ListaContatosPagina(),
        '/novo-contato': (context) => const FormContatoPagina(),
        '/editar-contato': (context) {
          final contato = ModalRoute.of(context)!.settings.arguments as Contato;
          return EditarContatoPagina(contato: contato);
        },
      },
    );
  }
}
