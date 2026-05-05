import 'package:flutter/material.dart';
import '../models/etudiant.dart';
import '../services/api_service.dart';
import '../widgets/etudiant_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Etudiant>> _futureEtudiants;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _futureEtudiants = _apiService.getEtudiants();
  }

  void _refresh() {
    setState(() {
      _futureEtudiants = _apiService.getEtudiants();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎓 Liste des Étudiants',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refresh,
            tooltip: 'Actualiser',
          ),
        ],
      ),
      body: FutureBuilder<List<Etudiant>>(
        future: _futureEtudiants,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Erreur de connexion\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _refresh, child: const Text('Réessayer')),
                ],
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucun étudiant trouvé.'));
          }

          final etudiants = snapshot.data!;
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.indigo.shade50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.people, color: Colors.indigo),
                    const SizedBox(width: 8),
                    Text(
                      '${etudiants.length} étudiant(s) trouvé(s)',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.indigo,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: etudiants.length,
                  itemBuilder: (context, index) {
                    return EtudiantCard(etudiant: etudiants[index]);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
