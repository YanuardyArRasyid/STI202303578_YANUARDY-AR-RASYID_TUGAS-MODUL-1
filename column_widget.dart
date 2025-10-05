import 'package:flutter/material.dart';

class ColumnWidgetPage extends StatelessWidget {
  const ColumnWidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Column Widget')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Text('Baris 1'),
          Text('Baris 2'),
          Text('Baris 3'),
        ],
      ),
    );
  }
}
