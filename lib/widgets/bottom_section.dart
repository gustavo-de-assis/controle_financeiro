import 'package:flutter/material.dart';
import 'bills_card.dart';
import 'recent_expenses_card.dart';

class BottomSection extends StatelessWidget {
  const BottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Expanded(flex: 3, child: RecentExpensesCard()),
          SizedBox(width: 16),
          Expanded(flex: 2, child: BillsCard()),
        ],
      ),
    );
  }
}
