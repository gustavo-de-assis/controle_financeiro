import 'package:flutter/material.dart';
import 'chart_column.dart';

class BarCharts extends StatelessWidget {
  const BarCharts({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(padding: EdgeInsets.all(3), child: ChartColumn());
  }
}
