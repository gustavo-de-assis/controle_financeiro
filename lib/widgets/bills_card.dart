import 'package:flutter/material.dart';

class BillsCard extends StatelessWidget {
  const BillsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(16),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contas a Pagar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'R\$ 1.240,00',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Text(
              'Próximo vencimento: 10/10',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
