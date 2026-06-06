import 'package:flutter/material.dart';
import 'lista_agendamentos_page.dart';

class AgendamentoPage extends StatefulWidget {
  const AgendamentoPage({super.key});

  @override
  State<AgendamentoPage> createState() => _AgendamentoPageState();
}

class _AgendamentoPageState extends State<AgendamentoPage> {
  final nomeController = TextEditingController();
  final telefoneController = TextEditingController();

  String barbeiroSelecionado = 'Júnior';
  String dataSelecionada = '';
  String horarioSelecionado = '';

  List<Map<String, String>> agendamentos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escritório Barbearia MJ'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.content_cut,
              size: 70,
              color: Color(0xFFD4AF37),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: telefoneController,
              keyboardType: TextInputType.phone,
              maxLength: 11,
              decoration: const InputDecoration(
                labelText: 'Telefone',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: dataSelecionada.isEmpty
                    ? 'Selecione a Data'
                    : dataSelecionada,
                border: const OutlineInputBorder(),
                suffixIcon: const Icon(Icons.calendar_month),
              ),
              onTap: () async {
                DateTime? data = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );

                if (data != null) {
                  setState(() {
                    dataSelecionada =
                        '${data.day.toString().padLeft(2, '0')}/'
                        '${data.month.toString().padLeft(2, '0')}/'
                        '${data.year}';
                  });
                }
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: horarioSelecionado.isEmpty
                  ? null
                  : horarioSelecionado,
              decoration: const InputDecoration(
                labelText: 'Horário',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: '08:00',
                  child: Text('08:00'),
                ),
                DropdownMenuItem(
                  value: '09:00',
                  child: Text('09:00'),
                ),
                DropdownMenuItem(
                  value: '10:00',
                  child: Text('10:00'),
                ),
                DropdownMenuItem(
                  value: '11:00',
                  child: Text('11:00'),
                ),
                DropdownMenuItem(
                  value: '14:00',
                  child: Text('14:00'),
                ),
                DropdownMenuItem(
                  value: '15:00',
                  child: Text('15:00'),
                ),
                DropdownMenuItem(
                  value: '16:00',
                  child: Text('16:00'),
                ),
                DropdownMenuItem(
                  value: '17:00',
                  child: Text('17:00'),
                ),
                DropdownMenuItem(
                  value: '18:00',
                  child: Text('18:00'),
                ),
              ],
              onChanged: (valor) {
                setState(() {
                  horarioSelecionado = valor!;
                });
              },
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: barbeiroSelecionado,
              decoration: const InputDecoration(
                labelText: 'Barbeiro',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Júnior',
                  child: Text('Júnior'),
                ),
                DropdownMenuItem(
                  value: 'Marcos David',
                  child: Text('Marcos David'),
                ),
                DropdownMenuItem(
                  value: 'Gutierre',
                  child: Text('Gutierre'),
                ),
              
                DropdownMenuItem(
                  value: 'Cairo Borges',
                  child: Text('Cairo Borges'),
                ),
              ],
              onChanged: (valor) {
                setState(() {
                  barbeiroSelecionado = valor!;
                });
              },
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  if (nomeController.text.isEmpty ||
                      telefoneController.text.length < 11 ||
                      dataSelecionada.isEmpty ||
                      horarioSelecionado.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Preencha todos os campos corretamente!',
                        ),
                      ),
                    );
                    return;
                  }

                  agendamentos.add({
                    'nome': nomeController.text,
                    'telefone': telefoneController.text,
                    'barbeiro': barbeiroSelecionado,
                    'data': dataSelecionada,
                    'horario': horarioSelecionado,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        '✓ Horário reservado com sucesso!',
                      ),
                    ),
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ListaAgendamentosPage(
                        agendamentos: agendamentos,
                      ),
                    ),
                  );

                  nomeController.clear();
                  telefoneController.clear();

                  setState(() {
                    dataSelecionada = '';
                    horarioSelecionado = '';
                  });
                },
                child: const Text(
                  'CONFIRMAR AGENDAMENTO',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}