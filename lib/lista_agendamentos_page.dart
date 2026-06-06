import 'package:flutter/material.dart';

class ListaAgendamentosPage extends StatelessWidget {
  final List<Map<String, String>> agendamentos;

  const ListaAgendamentosPage({
    super.key,
    required this.agendamentos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agendamentos'),
        centerTitle: true,
      ),
      body: agendamentos.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.event_busy,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Nenhum agendamento cadastrado',
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: agendamentos.length,
              itemBuilder: (context, index) {
                final item = agendamentos[index];

                return Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['nome'] ?? '',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Divider(height: 20),

                        Text(
                          '📞 Telefone: ${item['telefone'] ?? ''}',
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '💈 Barbeiro: ${item['barbeiro'] ?? ''}',
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '📅 Data: ${item['data'] ?? ''}',
                          style: const TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          '⏰ Horário: ${item['horario'] ?? ''}',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}