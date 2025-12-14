import 'package:controle_financeiro/widgets/circular_chart/radial_bar_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CircularChart extends StatelessWidget{
  const CircularChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            RadialBarChart(),
            SizedBox(
              height: 3,
            ),
          ],
        ),
      ),
    )
  }

}