import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/etudiant.dart';

class ApiService {
  // Remplacez par l'IP de votre machine
  static const String baseUrl = 'http://10.0.2.2:8080/api';

  Future<List<Etudiant>> getEtudiants() async {
    final response = await http.get(Uri.parse('$baseUrl/etudiants'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Etudiant.fromJson(json)).toList();
    } else {
      throw Exception('Impossible de charger les étudiants');
    }
  }
}
