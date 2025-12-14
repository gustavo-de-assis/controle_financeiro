import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
// Importe o modelo (ajuste o caminho conforme sua estrutura real)
import '../widgets/circular_chart/radial_bar_chart.dart';

class PieChartService {
  // Simula o delay de uma API real
  Future<List<PieCategoryData>> loadPieData() async {
    try {
      // 1. Caminho CORRETO conforme seu pubspec.yaml
      final String jsonString = await rootBundle.loadString('lib/mock/mock_pie_data.json');

      final List<dynamic> jsonResponse = json.decode(jsonString);

      // 2. Converte JSON para Objetos
      return jsonResponse.map((item) => PieCategoryData(
        category: item['category'],
        value: (item['value'] as num).toDouble(),
      )).toList();
    } catch (e) {
      print("Erro ao carregar JSON: $e");
      return []; // Retorna lista vazia para evitar crash
    }
  }
