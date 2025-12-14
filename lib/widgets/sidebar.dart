import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, // largura fixa da sidebar
      color: Colors.grey.shade200,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.white),
            child: Text(
              'Menu',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.black),
            title: const Text('Home', style: TextStyle(color: Colors.black)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.import_export, color: Colors.black87),
            title: const Text(
              'All Expenses',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.file_copy, color: Colors.black87),
            title: const Text(
              'Bills and Subscriptions',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.currency_exchange, color: Colors.black87),
            title: const Text(
              'Investments',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.credit_card, color: Colors.black87),
            title: const Text('Cards', style: TextStyle(color: Colors.black)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.track_changes, color: Colors.black87),
            title: const Text('Goals', style: TextStyle(color: Colors.black)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.tips_and_updates, color: Colors.black87),
            title: const Text(
              'Insights',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.timeline, color: Colors.black87),
            title: const Text(
              'Analytics',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.black87),
            title: const Text(
              'Settings',
              style: TextStyle(color: Colors.black),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
