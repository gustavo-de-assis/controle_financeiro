import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RadialBarChartCard extends StatefulWidget {
  const RadialBarChartCard({super.key});

  @override
  State<RadialBarChartCard> createState() => _RadialBarChartCardState();
}

class _RadialBarChartCardState extends State<RadialBarChartCard> {
  List<PieCategoryData> pieData = [];

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  Future<void> _loadMockData() async {
    final String response = await rootBundle.loadString(
      'assets/mock_pie_data.json',
    );
    final List<dynamic> data = json.decode(response);
    setState(() {
      pieData = data
          .map(
            (item) => PieCategoryData(
              category: item['category'],
              value: (item['value'] as num).toDouble(),
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (pieData.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    // Soma total para calcular percentual de cada categoria
    final double totalValue = pieData.fold(0, (sum, item) => sum + item.value);

    // Paleta de cores (você pode ajustar)
    final List<Color> colors = [
      const Color(0xFF2D2FF0),
      const Color(0xFFB5179E),
      const Color(0xFF22A560),
      const Color(0xFFF72585),
      const Color(0xFF7209B7),
    ];

    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.grey,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Título
            Row(
              children: const [
                Icon(Icons.pie_chart_rounded, color: Colors.grey, size: 24),
                SizedBox(width: 10),
                Text(
                  'Gastos por categoria',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Legenda
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: List.generate(pieData.length, (index) {
                final item = pieData[index];
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 20,
                      height: 10,
                      decoration: BoxDecoration(
                        color: colors[index % colors.length],
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(item.category, style: const TextStyle(fontSize: 14)),
                  ],
                );
              }),
            ),
            const SizedBox(height: 10),

            // Gráfico de rosca
            Expanded(
              child: SfRadialGauge(
                axes: [
                  RadialAxis(
                    radiusFactor: 0.8,
                    startAngle: 270,
                    endAngle: 270,
                    showLabels: false,
                    showTicks: false,
                    axisLineStyle: AxisLineStyle(
                      thickness: 25,
                      color: Colors.grey.shade200,
                    ),
                    pointers: pieData.asMap().entries.map((entry) {
                      final index = entry.key;
                      final item = entry.value;
                      final percentage = (item.value / totalValue) * 100;
                      return RangePointer(
                        value: percentage,
                        width: 25,
                        color: colors[index % colors.length],
                      );
                    }).toList(),
                    annotations: [
                      GaugeAnnotation(
                        widget: Text(
                          "${totalValue.toStringAsFixed(0)} R\$",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        angle: 270,
                        positionFactor: 0.1,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PieCategoryData {
  final String category;
  final double value;

  PieCategoryData({required this.category, required this.value});
}
