import 'package:flutter/material.dart';

class TelaFav extends StatefulWidget {
  const TelaFav({super.key});

  @override
  State<TelaFav> createState() => _TelaFavState();
}

class _TelaFavState extends State<TelaFav> {
  // Lista de exemplo de itens favoritados
  final List<Map<String, String>> itensFavoritos = [
    {'titulo': 'Notebook Gamer', 'categoria': 'Eletrônicos'},
    {'titulo': 'Curso de Flutter', 'categoria': 'Educação'},
    {'titulo': 'Cafeteira Expressa', 'categoria': 'Eletrodomésticos'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Favoritos'),
        backgroundColor: Colors.amber, // Cor combinando com o tema de favoritos
        centerTitle: true,
      ),
      // Se a lista estiver vazia, mostra uma mensagem. Se não, mostra os itens.
      body: itensFavoritos.isEmpty
          ? const Center(
              child: Text(
                'Nenhum favorito adicionado ainda! ❤️',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: itensFavoritos.length,
              itemBuilder: (context, index) {
                final item = itensFavoritos[index];
                
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 2,
                  child: ListTile(
                    leading: const Icon(Icons.favorite, color: Colors.red),
                    title: Text(
                      item['titulo'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item['categoria'] ?? ''),
                    // Botão de lixeira para remover o item da lista
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () {
                        // Modifica o estado interno da lista e atualiza a tela
                        setState(() {
                          itensFavoritos.removeAt(index);
                        });
                        
                        // Mostra um aviso rápido na parte inferior da tela
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item['titulo']} removido!')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
