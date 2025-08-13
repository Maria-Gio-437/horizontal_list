import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista Horizontal',
      theme: ThemeData(
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Cadastro de usuários'),
        ),
        body: ListsWithCards(),
      ),
    );
  }
}

class ListsWithCards extends StatefulWidget {
  ListsWithCards({super.key});

  @override
  State<ListsWithCards> createState() => _ListsWithCardsState();
}

class _ListsWithCardsState extends State<ListsWithCards> {
  final List<String> entries = <String>['A', 'B', 'C', 'D', 'E'];
  final List<int> colorCodes = <int>[600, 500, 100, 200, 300];
  late List<DateTime?> _datasDeNascimento;
  late List<String?> _sexosSelecionados;

  @override
  void initState() {
    super.initState();
    _datasDeNascimento = List<DateTime?>.filled(5, null);
    _sexosSelecionados = List<String?>.filled(5, null);
  }

  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(8),
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        return SizedBox(
          width: 250,
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Alinha tudo à esquerda
                children: <Widget>[
                  SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Nome Completo',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 16), // Espaço antes do campo

                  Text('Data de Nascimento', style: TextStyle(color: Colors.grey.shade700)),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _datasDeNascimento[index] == null
                              ? 'DD/MM/AAAA'
                              : '${_datasDeNascimento[index]!.day}/${_datasDeNascimento[index]!.month}/${_datasDeNascimento[index]!.year}',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      IconButton( // Botão com ícone para abrir o calendário
                        icon: Icon(Icons.calendar_today, color: Theme.of(context).primaryColor),
                        onPressed: () async {
                          final DateTime? dataSelecionada = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1920),
                            lastDate: DateTime.now(),
                          );

                          // Quando usuario seleciona uma data o estado é atualizado
                          if (dataSelecionada != null) {
                            setState(() {
                              _datasDeNascimento[index] = dataSelecionada;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                
                  SizedBox(height: 16),

                  DropdownButtonFormField<String>(
                    value: _sexosSelecionados[index],
                    decoration: InputDecoration(
                      labelText: 'Sexo',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Homem', child: Text('Homem')),
                      DropdownMenuItem(value: 'Mulher', child: Text('Mulher')),
                    ],
                    // Função chamada quando o usuário seleciona um novo item
                    onChanged: (String? novoValor) {
                      setState(() {
                        _sexosSelecionados[index] = novoValor;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
