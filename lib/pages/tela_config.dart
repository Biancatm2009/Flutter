import 'package:cardapp/pages/tela_perfil.dart';
import 'package:flutter/material.dart';

class TelaConfig extends StatelessWidget {
  const TelaConfig({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("  "),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color.fromARGB(255, 64, 64, 65),
              child: Icon(
                Icons.settings,
                size: 40,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            const SizedBox(height: 8),
            const Text(
              'CONFIGURAÇÕES',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: ListTile(
                leading: const Icon(Icons.flag),
                title: const Text('Idioma'),
                subtitle: const Text('Português(Brasil)'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.save),
                title: const Text('Salvos'),
                subtitle: const Text('(31) 99999-9999'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.notification_important),
                title: const Text('Notificações'),
               
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.help),
                title: const Text('Ajuda'),
                
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                print('Editar Perfil');
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaPerfil()));
              },
              icon: const Icon(Icons.edit),
              label: const Text(' Perfil'),
            ),
          ],
        ),
      ),
    );
  }
}
