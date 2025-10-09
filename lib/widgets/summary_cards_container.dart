import 'package:flutter/material.dart';
import 'info_card.dart';

class SummaryCardsContainer extends StatelessWidget {
  const SummaryCardsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount;
    if (screenWidth < 600) {
      crossAxisCount = 1;
    } else if (screenWidth < 1000) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 4;
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.8,
        children: const [
          InfoCard(
            icon: Icons.account_balance_wallet,
            title: "Account Balance",
            value: "₹8,98,450.00",
            subtitle: "6% more than last month",
            color: Colors.indigo,
            isPositive: true,
          ),
          InfoCard(
            icon: Icons.trending_down,
            title: "Monthly Expenses",
            value: "₹24,093.00",
            subtitle: "2% less than last month",
            color: Colors.pink,
            isPositive: false,
          ),
          InfoCard(
            icon: Icons.pie_chart,
            title: "Total Investment",
            value: "₹1,45,555.00",
            subtitle: "Updated recently",
            color: Colors.deepPurple,
            isPositive: true,
          ),
          InfoCard(
            icon: Icons.flag_circle,
            title: "Goal",
            value: "iPhone 17 Pro",
            subtitle: "Collect ₹75,000",
            color: Colors.orange,
            isPositive: true,
          ),
        ],
      ),
    );
  }
}
