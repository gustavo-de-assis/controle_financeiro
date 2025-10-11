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
            content: Placeholder(), // será substituído por gráfico
          ),
          StatCard(
            title: "Top Category",
            action: Text(
              "Recent ▼",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            content: Placeholder(), // mock gráfico pizza
          ),
        ],
      ),
    );
  }
}
