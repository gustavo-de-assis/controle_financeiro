import 'package:controle_financeiro/widgets/bar_chart/bar_charts.dart';
import 'package:controle_financeiro/widgets/bar_chart_card.dart';
import 'package:controle_financeiro/widgets/circular_chart/radial_bar_chart.dart';
import 'package:controle_financeiro/widgets/pie_chart_card.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'stat_card.dart';

class StatCardsContainer extends StatelessWidget {
  const StatCardsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.5,
        children: const [
          StatCard(
            title: "Monthly Expenses",
            action: Text(
              "Recent ▼",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            // content: BarChartCard(), // será substituído por gráfico
            content: BarCharts(),
          ),
          StatCard(
            title: "Top Category",
            action: Text(
              "2025 ▼",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            content: Expanded(child: RadialBarChartCard()),
          ),
        ],
      ),
    );
  }
}
