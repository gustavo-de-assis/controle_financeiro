import 'package:controle_financeiro/widgets/header_container.dart';
import 'package:flutter/material.dart';
import 'package:controle_financeiro/widgets/bottom_section.dart';
import 'package:controle_financeiro/widgets/sidebar.dart';
import 'package:controle_financeiro/widgets/stat_cards_container.dart';
import 'package:controle_financeiro/widgets/summary_cards_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(), // fixa à esquerda
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: const [
                  HeaderContainer(),
                  SummaryCardsContainer(),
                  StatCardsContainer(),
                  BottomSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
