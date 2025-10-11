import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final Widget content;
  final Widget? action;
  final Color? color;

  const StatCard({
    super.key,
    required this.title,
    required this.content,
    this.action,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: color ?? Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                if (action != null) action!,
              ],
            ),

            const SizedBox(height: 16),

            Expanded(child: Center(child: content)),
          ],
        ),
      ),
    );
  }
}
