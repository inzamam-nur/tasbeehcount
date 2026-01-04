// names_details.dart
import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  final int index;
  final String name;
  final String translation;

  const DetailsPage({
    Key? key,
    required this.index,
    required this.name,
    required this.translation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Name $index"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 16),
            Text(
              translation,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
