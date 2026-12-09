import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'detall_page.dart';
import 'personatge.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokédex',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Personatge> _personatges = [];

  final List<String> _nivells = [
    'Tots',
    'Bàsic',
    'Fase 1',
    'Fase 2',
    'Llegendari',
  ];
  String _nivellTriat = 'Tots';

  @override
  void initState() {
    super.initState();
    readJson();
  }

  // Llegeix el fitxer JSON i el passa a una llista de personatges
  Future<void> readJson() async {
    final String response = await rootBundle.loadString(
      'assets/personatges.json',
    );
    final data = await json.decode(response);
    setState(() {
      _personatges = (data['items'] as List)
          .map((item) => Personatge.fromJson(item))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Només els personatges del nivell triat
    List<Personatge> llista = _personatges;
    if (_nivellTriat != 'Tots') {
      llista = _personatges.where((p) => p.nivell == _nivellTriat).toList();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text('Pokédex'),
      ),
      body: Column(
        children: [
          // Filtre per nivell
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text('Nivell: '),
                DropdownButton<String>(
                  value: _nivellTriat,
                  items: _nivells.map((nivell) {
                    return DropdownMenuItem(value: nivell, child: Text(nivell));
                  }).toList(),
                  onChanged: (valor) {
                    setState(() {
                      _nivellTriat = valor!;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: llista.length,
              itemBuilder: (context, index) {
                final personatge = llista[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    leading: Image.asset(personatge.imatge, width: 50),
                    title: Text(personatge.nom),
                    subtitle: Text(
                      '${personatge.id} - ${personatge.tipus} - ${personatge.nivell}',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetallPage(personatge: personatge),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
