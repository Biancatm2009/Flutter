import 'package:flutter/material.dart';
import 'package:atividade4/pages/tela_home.dart';
import 'package:atividade4/pages/tela_cadastro.dart';

class TelaLogin extends StatefulWidget{
    const TelaLogin({super.key});

    @override
  State<StatefulWidget> createState() => _TelaLogin();
}

class _TelaLogin extends State<TelaLogin>{
    final TextEditingController emailController = TextEditingController();//guarda o texto digitado no input de email
    final TextEditingController senhaController = TextEditingController();//guarda o texto digitado no input de senha
 
bool emailValido(String email){
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');//Tem que ter texto antes do @, Tem que ter o símbolo @, Tem que ter texto depois do @
    return regex.hasMatch(email);
}

    String mensagemErro = "";

    @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 187, 230, 249),
    appBar: AppBar(
      backgroundColor: Color.fromARGB(255, 77, 146, 236),
        title: const Text("Login"),
    ),

    body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                    const Icon(
                        Icons.lock,
                        size: 80,
                        color: Colors.blue,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Tela de Login" , 
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                        "Digite seu e-mail",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 16,
                        ),
                    ),

                    const SizedBox(height: 30),

                    TextField(//criar um campo para digitar
                        controller: emailController,//liga o campo ao controlador
                        keyboardType: TextInputType.emailAddress,//define o tipo de teclado
                        decoration: const InputDecoration(
                            labelText: "Email",//nome do campo, fica a mostra para o úsuario
                            hintText: "igorLucas@cotemig.com",//texto exemplo dentro do input
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(40)),
                            ),
                            prefixIcon: Icon(Icons.email),
                        ),
                    ),

                    const SizedBox(height: 15),
                      
                    TextField(//criar um campo para digitar
                        controller: senhaController,//liga o campo ao controlador
                        keyboardType: TextInputType.emailAddress,//define o tipo de teclado
                        obscureText: true,//esconde o texto digitado
                        decoration: const InputDecoration(
                            labelText: "Senha",//nome do campo, fica a mostra para o úsuario
                            hintText: "Digite sua senha",//texto exemplo dentro do input
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(40)),
                            ),
                            prefixIcon: Icon(Icons.lock),
                        ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                        mensagemErro,
                        style: const TextStyle(
                            color: Color.fromARGB(255, 121, 3, 3),
                            fontWeight: FontWeight.bold
                        ),
                        textAlign: TextAlign.center,
                    ),
                  
                   const SizedBox(height: 20),


                  SizedBox(width: 140,
                    child:
                   ElevatedButton.icon(onPressed: (){
                    String email = emailController.text; //vai definir se o usuario colocou o email correto
                    String senha = senhaController.text; //vai definir se o usuario colocou o email correto
                      
                     if(!email.contains("@")) {
                        setState(() {
                          mensagemErro = "Digite um email válido ";
                          
                        });
                     }
                     else if(senha.isEmpty){
                        setState(() {  
                           mensagemErro = "Digite sua senha";
                        });
                        }

                     else{
                      Text(
                            mensagemErro,
                            style: const TextStyle(
                                color: Color.fromARGB(255, 0, 132, 155),
                                fontWeight: FontWeight.bold
                            ),
                            textAlign: TextAlign.center,
                          );
                      mensagemErro = "Login realizado com sucesso!";
                        Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => const TelaHome(),
                        ),
                      );
                     }   
                   }, 
                   icon: const Icon(Icons.login),
                   label: const Text("Entrar")
                    ),

                  ),
                  
                    SizedBox(height: 10),

                    SizedBox(width: 140,
                    child:  ElevatedButton.icon(onPressed: (){
                      //aqui vai ser a navegação para a tela de cadastro
                      Navigator.push(context, 
                        MaterialPageRoute(builder: (context) => const TelaCadastro()),
                      );
                    },
                    icon: const Icon(Icons.person_add),
                    label: const Text("Cadastrar")
                    ),
                  ),     
             ]
            ),
      )
     ),
    );
  }
}