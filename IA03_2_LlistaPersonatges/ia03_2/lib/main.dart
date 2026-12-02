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
  bool _carregant = true;

  // Nivells per filtrar la llista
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
    // Carreguem el JSON quan s'obre l'app, sense haver de prémer cap botó
    readJson();
  }

  // Llegeix el fitxer JSON i el converteix en una llista de personatges
  Future<void> readJson() async {
    final String response = await rootBundle.loadString(
      'assets/personatges.json',
    );
    final data = json.decode(response);
    setState(() {
      _personatges = (data['items'] as List)
          .map((item) => Personatge.fromJson(item))
          .toList();
      _carregant = false;
    });
  }

  // Retorna només els personatges del nivell triat
  List<Personatge> get _llistaFiltrada {
    if (_nivellTriat == 'Tots') {
      return _personatges;
    }
    return _personatges.where((p) => p.nivell == _nivellTriat).toList();
  }

  // Obre la pantalla de detall i espera la puntuació nova
  Future<void> obrirDetall(Personatge personatge) async {
    final int? novaPuntuacio = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetallPage(personatge: personatge),
      ),
    );

    if (novaPuntuacio != null) {
      setState(() {
        personatge.puntuacio = novaPuntuacio;
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Has puntuat ${personatge.nom} amb un $novaPuntuacio'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text('La Pokédex de l\'Albert'),
      ),
      body: _carregant
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Filtre per nivells
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    spacing: 8,
                    children: _nivells.map((nivell) {
                      return ChoiceChip(
                        label: Text(nivell),
                        selected: _nivellTriat == nivell,
                        onSelected: (_) {
                          setState(() {
                            _nivellTriat = nivell;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
                // Llista de personatges
                Expanded(
                  child: ListView.builder(
                    itemCount: _llistaFiltrada.length,
                    itemBuilder: (context, index) {
                      final personatge = _llistaFiltrada[index];
                      return targetaPersonatge(personatge);
                    },
                  ),
                ),
              ],
            ),
    );
  }

  // Targeta de cada personatge de la llista
  Widget targetaPersonatge(Personatge personatge) {
    return Card(
      key: ValueKey(personatge.id),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => obrirDetall(personatge),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              // Hero fa l'animació de la imatge en obrir el detall
              Hero(
                tag: personatge.id,
                child: CircleAvatar(
                  radius: 38,
                  backgroundColor: personatge.color.withValues(alpha: 0.2),
                  child: Image.asset(personatge.imatge, width: 64),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      personatge.nom,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${personatge.id}  ·  ${personatge.tipus}  ·  ${personatge.nivell}',
                      style: TextStyle(color: personatge.color),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        Text(' ${personatge.puntuacio} / 10'),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
