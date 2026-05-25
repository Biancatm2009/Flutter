import 'package:flutter/material.dart';

class TelaMetas extends StatefulWidget {
  const TelaMetas({super.key});

  @override
  State<TelaMetas> createState() => _DesafiosPageState();
}

class _DesafiosPageState extends State<TelaMetas> {
  // Lista de desafios com status de conclusão
  final List<Map<String, dynamic>> _desafios = [
    {'titulo': 'Beber 2L de água', 'concluido': false, 'pontos': 10},
    {'titulo': 'Estudar Flutter por 30 min', 'concluido': false, 'pontos': 25},
    {'titulo': 'Ler 5 páginas de um livro', 'concluido': false, 'pontos': 15},
    {'titulo': 'Fazer um alongamento', 'concluido': false, 'pontos': 10},
  ];

  // Função para calcular a porcentagem de progresso
  double get _progresso {
    if (_desafios.isEmpty) return 0.0;
    int concluidos = _desafios.where((d) => d['concluido'] == true).length;
    return concluidos / _desafios.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Desafios do Dia'),
        backgroundColor: Colors.deepOrange, // Cor bem energética
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Painel de Progresso
            Card(
              color: Colors.deepOrange.shade50,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Seu Progresso',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${(_progresso * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: _progresso,
                      backgroundColor: Colors.grey.shade300,
                      color: Colors.deepOrange,
                      minHeight: 10,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Tarefas de Hoje:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Lista de Desafios Dinâmica
            Expanded(
              child: ListView.builder(
                itemCount: _desafios.length,
                itemBuilder: (context, index) {
                  final desafio = _desafios[index];
                  return CheckboxListTile(
                    title: Text(
                      desafio['titulo'],
                      style: TextStyle(
                        decoration: desafio['concluido']
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: desafio['concluido'] ? Colors.grey : Colors.black,
                      ),
                    ),
                    subtitle: Text('+${desafio['pontos']} XP'),
                    value: desafio['concluido'],
                    activeColor: Colors.deepOrange,
                    onChanged: (bool? valor) {
                      // O setState atualiza o checkbox e a barra de progresso no topo
                      setState(() {
                        _desafios[index]['concluido'] = valor;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
