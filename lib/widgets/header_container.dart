import 'package:controle_financeiro/widgets/clock.dart';
import 'package:flutter/material.dart';

class HeaderContainer extends StatelessWidget {
  const HeaderContainer({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              const Text(
                'Hello, Gustavo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                'Keep track of your finances!',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          Clock(),
          SizedBox(
            width: 500,
            child: SearchBar(
              hintText: 'Search',
              backgroundColor: WidgetStateProperty.all(Colors.white),
              leading: const Icon(Icons.search),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
            ),
          ),
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              'https://img.icons8.com/?size=48&id=20751&format=png',
            ),
          ),
        ],
      ),
    );
  }
}
