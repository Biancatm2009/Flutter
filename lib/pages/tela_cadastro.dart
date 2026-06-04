import 'package:flutter/material.dart';
import 'package:atividade4/pages/tela_home.dart';
import 'package:atividade4/pages/tela_login.dart';

class TelaCadastro extends StatefulWidget{
    const TelaCadastro({super.key});

    @override
  State<StatefulWidget> createState() => _TelaCadastro();
}

class _TelaCadastro extends State<TelaCadastro>{
    final TextEditingController emailController = TextEditingController();//guarda o texto digitado no input de email
    final TextEditingController senhaController = TextEditingController();//guarda o texto digitado no input de senha 
    final TextEditingController nomeController = TextEditingController();//
    final TextEditingController senhaConfirmacaoController = TextEditingController();//
    Color corMensagem = Colors.red;

    String mensagemErro = "";
@override
  Widget build(BuildContext context){
        return Scaffold(
          backgroundColor: Color.fromARGB(255, 206, 236, 231),
        appBar: AppBar(
            backgroundColor: Color.fromARGB(255, 238, 247, 171),
            title: const Text("Cadastro"),
        ),

        body: Center(
          child: SafeArea(
          child: Padding(
            padding : const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // eixo vertical
              crossAxisAlignment: CrossAxisAlignment.center,
             children: [
                const Icon(
                    Icons.person_add,  
                    size: 80,
                    color: Colors.blue,                           
                ),

                const SizedBox(height: 30),
                    

                TextField(
                    controller: nomeController,
                    decoration: const InputDecoration(
                       hintText: "Digite seu nome completo",
                        labelText: "Nome ",
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                    ),
                ),

                SizedBox(height: 20),

                TextField(
                    controller: emailController,
                    decoration: const InputDecoration(
                       hintText: "Digite seu e-mail",
                        labelText: "E-mail ",
                        prefixIcon: Icon(Icons.email),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                    ),
                ),

                SizedBox(height: 20),

                TextField(
                    controller: senhaController,
                      obscureText: true,
                    decoration: const InputDecoration(
                       hintText: "Digite sua senha",
                        labelText: "Senha ",
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                    ),
                ),

                SizedBox(height: 20),

                TextField(
                    controller: senhaConfirmacaoController,
                    obscureText: true,
                    decoration: const InputDecoration(
                       hintText: "Confirme sua senha",
                        labelText: "Confirmar Senha ",
                        prefixIcon: Icon(Icons.lock),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                    ),
                 ),

                 SizedBox(height: 20),

               SizedBox(
                width:200,
               child: ElevatedButton.icon(onPressed: (){

                if(nomeController.text.isEmpty || 
                    emailController.text.isEmpty || 
                    senhaController.text.isEmpty || 
                    senhaConfirmacaoController.text.isEmpty){
                    setState(() {
                      mensagemErro = "Preencha todos os campos ";
                      corMensagem = Colors.red;
                    });
                } 
                else if(emailController.text.isEmpty || !emailController.text.contains("@")){
                    setState(() {
                      mensagemErro = "Digite um e-mail válido ";
                      corMensagem = Colors.red;
                    });
                }

                else if(senhaController.text.length < 6){
                    setState(() {
                      mensagemErro = "Sua senha deve ter pelo menos 6 caracteres ";
                      corMensagem = Colors.red;
                    });
                }

                else if(senhaConfirmacaoController.text != senhaController.text){
                    setState(() {
                      mensagemErro = "As senhas não são iguais";
                        corMensagem = Colors.red;
                    });
                }
                else{
                  setState(() {
                    mensagemErro = "Cadastro realizado com sucesso!";
                    corMensagem = Colors.green;
                    });
                   }                  
                 },                
                  label: const Text("Cadastrar"),
                 icon: const Icon(Icons.check),
                 style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                    ),
                 ),
                 ),
               ),
                 SizedBox(height: 20),

                 SizedBox(
                width:210,
               child: ElevatedButton.icon(onPressed: (){
                Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => const TelaLogin(),
                        ),
                      );

                 }, label: const Text("Voltar para Login"),
                 icon: const Icon(Icons.arrow_back),
                 style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 238, 247, 171),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                    ),
                 ),
                 ),
               ),
                SizedBox(height: 20),

                  Text(
                    mensagemErro,
                    style:  TextStyle(
                        color: corMensagem,
                        fontSize: 14,
                    ),
                  ),
               ]
              )
             )
            )
          )
        );  
      }  
    } 