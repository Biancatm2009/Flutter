import 'package:flutter/material.dart';
import "package:atividade4/pages/tela_login.dart";

class TelaHome extends StatefulWidget{
    const TelaHome({super.key});

    @override
  State<StatefulWidget> createState() => _TelaHome();
}

class _TelaHome extends State<TelaHome>{

  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(
      backgroundColor: Color.fromARGB(255, 238, 247, 171),
      title: const Text(
        "Tela Principal",
        style: TextStyle(
          color: Color.fromARGB(255, 34, 2, 0),
          fontWeight: FontWeight.bold,
          fontFamily: "Noto Sans",
        ),
        ),
    ),

    body:  Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [Icon(
            Icons.home,
            size: 80,
            color: Color.fromARGB(255, 0, 50, 126),
          ),

           SizedBox(height: 20),

      Text(
        "Bem-vindo à tela principal!",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(207, 0, 69, 166),
        ),
         ),   

         SizedBox(height: 3),

         Text(
          "Login realizado com sucesso",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: Color.fromARGB(255, 1, 64, 70),
          ),
         ),

          SizedBox(height: 20),

SizedBox(
          width: 160,
          child:
            ElevatedButton.icon(onPressed: (){
              Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => const TelaLogin(),
                        ),
                      );
            }, label: const Text("Sair"),
            icon: const Icon(Icons.exit_to_app),
            ),
      )
        ], 
       ),
      ),
    ),
   );
  }
} 