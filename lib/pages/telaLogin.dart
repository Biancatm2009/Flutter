import 'package:flutter/material.dart';

class Telalogin extends StatefulWidget{
  const Telalogin({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TelaLogin();
  }
}

class _TelaLogin extends State<Telalogin>{
  bool expandido = false;
  String humor = "";
  String btnClicado = "";

  @override
  Widget build(BuildContext context) {
   return Scaffold(
 appBar: AppBar(
  title: const Text("AppHumor"),
),
body: SafeArea(
  child: Padding(
    padding: EdgeInsets.all(20),
    child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                  if (btnClicado == "feliz")
      const Text(
        "Hoje estou feliz!",
        style: TextStyle(
          color: Color.fromARGB(255, 236, 213, 4),
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
    if (btnClicado == "triste")
      const Text(
        "Hoje estou triste...",
        style: TextStyle(
          color: Color.fromARGB(255, 14, 14, 14),
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
    if (btnClicado == "neutro")
      const Text(
        "Hoje estou neutro",
        style: TextStyle(
          color: Colors.grey,
          fontSize: 26,
          fontWeight: FontWeight.bold,
        ),
      ),
               
              
              const SizedBox(height: 10),

              const Text(
                "Clique no card para animar tamanho, cor e borda"
               ),

                  const SizedBox(height: 30),

                  GestureDetector(//detecta Gestos do úsuario
                    onTap: () {//executa uma ação qnd o úsuario clica
                    setState(() {
                      expandido = !expandido; //inverção do valor da váriavel
                     });     
                  },

                   child: AnimatedContainer(//animação do container
                    duration: const Duration(seconds: 1),//define tempo de duração da animação

                    width: expandido ? 300 : 180,//define largura a partir da variavel expandido
                    height: expandido ? 300 : 180,//condição ? valorSeTrue : valorSefalse

                    decoration: BoxDecoration(                    
                      color: btnClicado == "feliz"? Colors.blue 
                      : btnClicado == "triste" ? Colors.red 
                      : btnClicado == "neutro" ? Colors.grey
                : Colors.orange,
                    borderRadius: BorderRadius.circular(
                    btnClicado == "feliz" ? 60 : btnClicado == "triste"  ? 60 :60,
                       
                     ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                         
                          Icon(
                          btnClicado == "feliz" ? Icons.emoji_emotions
                          : btnClicado == "triste" ? Icons.sentiment_dissatisfied 
                          : Icons.sentiment_neutral,
                        color:  Colors.white,
                            size: 40,
                            ),

                          const SizedBox(height: 10),

                           const Text(
          "Clique",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        if (btnClicado == "feliz")
          const Text(
            "Hoje estou feliz!",
            style: TextStyle(color: Colors.white),
          ),
        if (btnClicado == "triste")
          const Text(
            "Quero chorar!",
            style: TextStyle(color: Colors.white),
          ),
        if (btnClicado == "neutro")
          const Text(
            "Estou tranquilo(a) hoje",
            style: TextStyle(color: Colors.white),
                   ),
                  ],
                 ),
                ),
               ),
             ),
                SizedBox(height: 20),
                ElevatedButton.icon(
                  icon: Icon(Icons.emoji_emotions),
                  onPressed:(){ 

                    setState(() {
                      expandido = !expandido;  
                      btnClicado = "feliz";
                    });
                  },
                  label: Text("humor - Feliz"),
                  
                  ), 

                  SizedBox(height: 20),
                  
                ElevatedButton.icon(
                  icon: Icon(Icons.mood_bad),
                  onPressed:(){ 

                    setState(() {
                      expandido = !expandido;  
                      btnClicado = "triste";                   
                    });
                  },
                  label: Text("humor - triste"),
                  
                  ), 

                  SizedBox(height: 20),

                ElevatedButton.icon(
                  icon: Icon(Icons.sentiment_dissatisfied),
                  onPressed:(){ 

                    setState(() {
                      expandido = !expandido; 
                      btnClicado = "neutro";                    
                    });
                  },
                  label: Text("humor - Neutro"),
                  
                  ), 
             ],//children
           ),
     )
    ),
   );
  }
}