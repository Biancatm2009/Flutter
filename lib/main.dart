import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import "package:atividade4/pages/tela_login.dart";


void main() {
  runApp(
    DevicePreview(//Vizualizar a tela em forma de celular
      builder: (context) => MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(//configurar
      debugShowCheckedModeBanner: false,

      theme: ThemeData(//tema geral
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        secondary: Colors.amber
        )
      ),

      home: const TelaLogin(),//página principal(primeira tela)
    );
  }
}




