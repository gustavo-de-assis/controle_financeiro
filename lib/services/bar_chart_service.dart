import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class BarChartService {
  /// Lê os dados do arquivo JSON localizado em assets/services/mock_bar_data.json
  Future<List<Map<String, dynamic>>> loadBarData() async {
    final String jsonString = await rootBundle.loadString(
      'lib/mock/mock_bar_data.json',
    );
    final List<dynamic> jsonResponse = json.decode(jsonString);
    return jsonResponse.cast<Map<String, dynamic>>();
  }
}
